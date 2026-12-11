#!/bin/bash
# NOTE: BusyBox-compatible script (HA OS). Avoid GNU-only flags (e.g., find -printf, stat).
set -euo pipefail

# -------------------------
# Bash safety tweaks
# -------------------------
shopt -s nullglob  # Prevent unmatched globs from returning literal strings

# -------------------------
# Configuration
# -------------------------
BACKUP_DIR="/share/NAS_Share/Backup"
MOUNT_DIR="/share/NAS_Share"  # must be a mountpoint; set to "" to skip the check
TYPE="${1:-}"                 # backup type: hourly, daily, weekly, monthly
DRY_RUN_RAW="${2:-0}"         # flexible dry-run param: 1/0/true/false/yes/no
DEBUG_RAW="${3:-0}"           # flexible debug param: 1/0/true/false/yes/no
MIN_FILES=3                   # safety net: always leave at least this many backups

# -------------------------
# Flexible Dry-Run Parsing
# -------------------------
case "${DRY_RUN_RAW,,}" in
    1|true|yes) DRY_RUN=1 ;;
    0|false|no|"") DRY_RUN=0 ;;
    *)
        echo "Invalid DRY_RUN value '$DRY_RUN_RAW', defaulting to 0" >&2
        DRY_RUN=0
        ;;
esac

# -------------------------
# Flexible Debug Parsing
# -------------------------
case "${DEBUG_RAW,,}" in
    1|true|yes) DEBUG=1 ;;
    0|false|no|"") DEBUG=0 ;;
    *) DEBUG=0 ;;
esac

# -------------------------
# Debug logging (stderr, so stdout stays pure JSON for from_json)
# -------------------------
log() {
    if [[ "$DEBUG" -eq 1 ]]; then
        echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" >&2
    fi
}

# -------------------------
# JSON escaping function
# -------------------------
json_escape() {
    local s="$1"
    s="${s//\\/\\\\}"   # escape backslashes
    s="${s//\"/\\\"}"   # escape double quotes
    s="${s//$'\n'/\\n}" # escape newlines
    printf '%s' "$s"
}

log "Backup type: $TYPE"
log "Backup directory: $BACKUP_DIR"
log "Dry-run mode: $DRY_RUN"
log "Debug logging: $DEBUG"

# -------------------------
# Validate TYPE, mount and BACKUP_DIR
# -------------------------
if [[ -z "$TYPE" ]]; then
  echo "ERROR: no backup type specified" >&2
  exit 1
fi

if [[ -n "$MOUNT_DIR" ]] && command -v mountpoint >/dev/null 2>&1; then
  if ! mountpoint -q "$MOUNT_DIR"; then
    echo "ERROR: '$MOUNT_DIR' is not mounted" >&2
    exit 2
  fi
fi

if [[ ! -d "$BACKUP_DIR" ]]; then
  echo "ERROR: backup directory '$BACKUP_DIR' does not exist or is not mounted" >&2
  exit 2
fi

# -------------------------
# Determine pattern and retention (GFS)
# find -mtime +N matches files older than N+1 full days
# (e.g. +2 = at least 3 days old).
# -------------------------
case "$TYPE" in
  hourly)
    PATTERN="Hourly*Backup*.tar"
    MTIME="+2"
    ;;
  daily)
    PATTERN="Daily*Backup*.tar"
    MTIME="+7"
    ;;
  weekly)
    PATTERN="Weekly*Backup*.tar"
    MTIME="+45"
    ;;
  monthly)
    PATTERN="Monthly*Backup*.tar"
    MTIME="+90"
    ;;
  *)
    echo "ERROR: invalid backup type '$TYPE'" >&2
    exit 3
    ;;
esac

log "Pattern: $PATTERN, MTIME: $MTIME"

# -------------------------
# Collect all files for safety guard
# -------------------------
mapfile -d '' ALL_FILES < <(find "$BACKUP_DIR" -maxdepth 1 -name "$PATTERN" -type f -print0)
TOTAL_FILES=${#ALL_FILES[@]}

log "Total files matching pattern: $TOTAL_FILES"

# -------------------------
# Files older than the retention window (lookup table)
# -------------------------
declare -A IS_OLD=()
while IFS= read -r -d '' f; do
    IS_OLD["$f"]=1
done < <(find "$BACKUP_DIR" -maxdepth 1 -name "$PATTERN" -type f -mtime "$MTIME" -print0)

# -------------------------
# Sort ALL files oldest first in ONE ls call (no xargs chunking),
# then keep only the expired ones -> order stays globally correct
# -------------------------
FILES_TO_DELETE=()
if (( TOTAL_FILES > 0 )); then
    while IFS= read -r f; do
        if [[ -n "${IS_OLD[$f]:-}" ]]; then
            FILES_TO_DELETE+=("$f")
        fi
    done < <(ls -1tr -- "${ALL_FILES[@]}")
fi

NUM_TO_DELETE=${#FILES_TO_DELETE[@]}
log "Files considered for deletion (oldest first):"
for f in "${FILES_TO_DELETE[@]}"; do
    log "  $f"
done
log "Initial number of files to delete: $NUM_TO_DELETE"

# Apply minimum file guard: keep at least MIN_FILES backups (the newest ones)
if (( TOTAL_FILES - NUM_TO_DELETE < MIN_FILES )); then
    NUM_TO_DELETE=$(( TOTAL_FILES - MIN_FILES ))
    if (( NUM_TO_DELETE < 0 )); then
        NUM_TO_DELETE=0
    fi
    if (( NUM_TO_DELETE > 0 )); then
        FILES_TO_DELETE=( "${FILES_TO_DELETE[@]:0:$NUM_TO_DELETE}" )
    else
        FILES_TO_DELETE=()
    fi
fi
NUM_TO_DELETE=${#FILES_TO_DELETE[@]}

log "Number of files to delete after MIN_FILES guard: $NUM_TO_DELETE"

# -------------------------
# Compute space to free (BusyBox-safe)
# -------------------------
TOTAL_BYTES=0
FILE_LIST_JSON="["

for f in "${FILES_TO_DELETE[@]}"; do
    [[ -f "$f" ]] || continue
    # ls -ln only reads metadata. Do NOT use 'wc -c': BusyBox wc reads the whole
    # file, which is very slow for multi-GB files on a NAS.
    SIZE=$(ls -ln -- "$f" | awk '{print $5}')
    TOTAL_BYTES=$(( TOTAL_BYTES + SIZE ))
    FILE_LIST_JSON+="\"$(json_escape "$f")\","
    log "File: $f, Size: $SIZE bytes"
done

# Remove trailing comma for JSON
FILE_LIST_JSON="${FILE_LIST_JSON%,}]"

SIZE_MB=$(awk "BEGIN {printf \"%.2f\", $TOTAL_BYTES/1024/1024}")
SIZE_GB=$(awk "BEGIN {printf \"%.2f\", $TOTAL_BYTES/1024/1024/1024}")
log "Total space to free: $TOTAL_BYTES bytes ($SIZE_MB MB / $SIZE_GB GB)"

# -------------------------
# Dry-run vs actual deletion
# -------------------------
DELETED_COUNT=0
if [[ "$DRY_RUN" -eq 1 ]]; then
    RESULT_MSG="Dry-run [$TYPE]: would delete ${#FILES_TO_DELETE[@]} file(s), freeing ${SIZE_MB} MB (${SIZE_GB} GB)"
else
    for f in "${FILES_TO_DELETE[@]}"; do
        # Catch errors so 'set -e' does not abort the script
        if ERR_MSG=$(rm -f "$f" 2>&1); then
            log "Deleted file: $f"
            ((++DELETED_COUNT))
        else
            log "Warning: rm reported an issue for $f: $ERR_MSG"
            # Give the NAS 5 seconds to settle (large files)
            sleep 5

            # Check whether the deletion succeeded server-side despite the error
            if [[ -e "$f" ]]; then
                echo "ERROR: Failed to delete $f. Message: $ERR_MSG" >&2
                exit 4
            else
                log "File $f was deleted successfully despite the timeout error. Proceeding."
                ((++DELETED_COUNT))
            fi
        fi
    done
    RESULT_MSG="Cleanup [$TYPE]: deleted $DELETED_COUNT file(s), freed ${SIZE_MB} MB (${SIZE_GB} GB)"
fi

log "$RESULT_MSG"

# -------------------------
# Free space on the backup share (after deletion)
# Available is the third field from the end, which also works if df wraps lines
# -------------------------
FREE_KB=$(df -k "$BACKUP_DIR" 2>/dev/null | awk 'END{print $(NF-2)}')
[[ "$FREE_KB" =~ ^[0-9]+$ ]] || FREE_KB=0
TOTAL_KB=$(df -k "$BACKUP_DIR" 2>/dev/null | awk 'END{print $(NF-4)}')
[[ "$TOTAL_KB" =~ ^[0-9]+$ ]] || TOTAL_KB=0
FREE_GB=$(awk "BEGIN {printf \"%.2f\", $FREE_KB/1024/1024}")
TOTAL_GB=$(awk "BEGIN {printf \"%.2f\", $TOTAL_KB/1024/1024}")
log "Free space on share: $FREE_GB GB of $TOTAL_GB GB"

# -------------------------
# JSON Summary Output (stdout only)
# -------------------------
cat <<EOF
{
  "type": "$TYPE",
  "dry_run": $( [[ "$DRY_RUN" -eq 1 ]] && echo true || echo false ),
  "total_files": $TOTAL_FILES,
  "files_to_delete": ${#FILES_TO_DELETE[@]},
  "files_deleted": $DELETED_COUNT,
  "space_to_free_MB": $SIZE_MB,
  "space_to_free_GB": $SIZE_GB,
  "free_GB": $FREE_GB,
  "total_GB": $TOTAL_GB,
  "files": $FILE_LIST_JSON
}
EOF
