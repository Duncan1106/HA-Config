# Device Sentinel v0.31.12 Silence Episodes

Written 19 December 2026 at 08:00 (daily brief)

How to read this file: [The Diagnostic Reports](https://github.com/TheThinkingHome/device_sentinel/wiki/The-Diagnostic-Reports) on the Device Sentinel wiki.

One row per episode: a device whose silence passed its own learned basis. Devices reporting within their rhythm never appear. An episode closes when the device reports again (resumed) or when something intervened (a reboot, a bridge reconnect). SILENT FOR is the whole silence: up to the moment it ended, or up to now while the device is still silent. LAG is how long after an intervention the device took to speak, and what it is counted from: seconds means the intervention revived it, hours means it was never stuck, and "not yet" means the device has not spoken since. An episode waiting on that first word counts as still silent. LEARNED says whether the completed gap reached the statistics, and why not when it did not. UNAVAIL is how long the device read unavailable when a taint excluded the gap, recorded so the debounce can be tuned from real spread rather than a guess. Kept 14 days; 0 episode(s), 0 still silent.

No device has been silent past its own rhythm since this record began.
