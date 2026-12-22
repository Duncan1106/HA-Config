# Device Sentinel v0.31.12 Learned Statistics

Written 22 December 2026 at 08:00 (daily brief)

How to read this file: [The Diagnostic Reports](https://github.com/TheThinkingHome/device_sentinel/wiki/The-Diagnostic-Reports) on the Device Sentinel wiki.

All series read newest first. SIGNAL is each device's daily low, its time-weighted 5th percentile, over the last 30 days. A bad day, one whose low fell below that day's bad-day line, is ~~struck~~; the lowest day is **bold**; a rail-only day shows as a dash. ITS NORMAL and BAD-DAY LINE are today's, the figures the dashboard shows on the device's page: a link is weak on a day its low falls below the bad-day line. A warning sign at the front of the cell marks a device that spoke for three days and said nothing but the rail fill value: a stuck reading that shows as perfect signal and is the opposite, a near-certain fault worth a power cycle or a re-bind. BAT LEVEL is the daily battery level, with any reading at or below the low threshold **bold**. excl means signal-muted: still recorded, not judged.

STATUS is Reported (judged for everything) or Muted with the reason in parentheses: GLB global (all judgment off), BAT battery, SIG signal, FRZ freeze, UNAV unavailable. GLB shows alone; the section reasons combine, Muted (BAT, FRZ). A muted device keeps recording; muting suppresses judgment, not observation.

Rule: a device's freeze window is the shorter of two rhythms, plus the grace margin. TRIMMED is the **Trimmed Maximum**: of the last 14 days' longest gaps, the top 1 are ~~set aside~~ and the longest of the rest is the rhythm. k=1 once a device has 7 daily maxima; below that nothing is trimmed and the window basis is the plain maximum (too few samples to tell an outlier from the rhythm).

LOG-NORMAL is the **Log-Normal Percentile**: from a device's 28th day, over up to its last 42, it works on the logarithm of each day's longest gap, sets aside every day more than 2.5 spreads above or below the mean, again until none is, and takes the mean of the rest plus 1.2816 spreads, the 90th-percentile day; the spread never reads below 0.15. A firmware update, a battery change or a re-pair starts its days again. RULE IN USE names the shorter, with the days it read; WINDOW is the wait judgment uses. DAYS READ / SET ASIDE and TYPICAL / SPREAD are the Log-Normal Percentile's working: TYPICAL is the device's usual longest gap and SPREAD how far its days scatter around it, as a share.

From Dec 21 16:05: 0 device(s) waited on the Trimmed Maximum and 0 on the Log-Normal Percentile at the fold; 0 frozen listing(s) were made under the Log-Normal Percentile, 0 of them by a device that spoke again before the Trimmed Maximum would have listed it.

Tunables: grace 300 s, storm 15 devices/2 s (exempt at 10/h), taint debounce 10 min + 10% of window, arming floor 7 days, judge on 14 days, keep 180 days.

## Devices With a Fault (24)

As of 22 December 2026 at 08:00. Every device with a fault, grouped by family. A duration is how long the fault had lasted when this was written. The tag is the problem list state: open, acknowledged (silenced from notifications, still shown here), or removed from the list by hand while the fault persists.

### Freeze

- **Ankleidezimmer Pflanzenlampe** (unavailable) for 1 day 12h [○ open]
- **esp32 c3 mini - goe22-controll** (never_reported) for 1 day 6h [○ open]
- **GX53 B1** (never_reported) for 1 day 6h [○ open]
- **GX53 B2** (never_reported) for 1 day 6h [○ open]
- **GX53 C1** (never_reported) for 1 day 6h [○ open]
- **GX53 C2** (never_reported) for 1 day 6h [○ open]
- **GX53 G1** (never_reported) for 1 day 6h [○ open]
- **GX53 G2** (never_reported) for 1 day 6h [○ open]
- **GX53 G3** (never_reported) for 1 day 6h [○ open]
- **GX53 G4** (never_reported) for 1 day 6h [○ open]
- **GX53 G5** (never_reported) for 1 day 6h [○ open]
- **GX53 S1** (never_reported) for 1 day 6h [○ open]
- **GX53 S2** (never_reported) for 1 day 6h [○ open]
- **GX53 SM1** (never_reported) for 1 day 6h [○ open]
- **GX53 SM2** (never_reported) for 1 day 6h [○ open]
- **GX53 SO1** (never_reported) for 1 day 6h [○ open]
- **GX53 SO2** (never_reported) for 1 day 6h [○ open]
- **GX53 SO3** (never_reported) for 1 day 6h [○ open]
- **GX53 SO4** (never_reported) for 1 day 6h [○ open]
- **Pool Pumpe** (never_reported) for 1 day 6h [○ open]
- **Smart Valve controller** (never_reported) for 1 day 6h [○ open]
- **Tibber Pulse+Bridge** (never_reported) for 1 day 6h [○ open]
- **Velux WLR 160** (never_reported) for 1 day 6h [○ open]
- **Wintergarten Plant Light** (never_reported) for 1 day 6h [○ open]

## Learned Statistics

| DEVICE (INTEGRATION) | STATUS | GAPS (K=1) | TRIMMED | LOG-NORMAL | RULE IN USE | WINDOW | DAYS READ / SET ASIDE | TYPICAL / SPREAD | CLOCK | EVENTS | SIGNAL | ITS NORMAL | BAD-DAY LINE | BAT LEVEL (floors alkaline 10% / lithium 20% / rechargeable 20%) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| AC Din Rail Switch (tuya_local) | Reported | 39s, 41s, **47s** | - | - | not armed | - | - | - | clock | 18042 | - | - | - | - |
| Aeotec Repeater 2 (mqtt) | Reported | 2h, 1h, **4h** | - | - | not armed | - | - | - | clock | 485 | 113.48 **102.76** 120.22 | - | - | - |
| Alii Fig (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Alocasia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Alocasia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Alocasia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Alocasia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Alocasia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Alocasia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Alocasia boyceana (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Alocasia Dragons Breath (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Alocasia scalprum (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Aloe Vera (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Aloe Vera (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Amazonian Zebra Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Angel wings (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Angel wings (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Ankleidezimmer Pflanzenlampe (mqtt) | Reported | 8m, **17m** | - | - | not armed | - | - | - | clock | 4014 | **92.98** 107.01 | - | - | - |
| Aqara Vibration & Gilt Sensor (mqtt) | Reported | 1h, 2h, **2h** | - | - | not armed | - | - | - | clock | 558 | 36.58 **20.99** 40.53 | - | - | 50% |
| Arrowhead plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1180 | - | - | - | - |
| Arrowhead plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Autos Tapo (frigate) | Reported | **39s**, 34s, 11s | - | - | not armed | - | - | - | clock | 85450 | - | - | - | - |
| Backofen (tasmota) | Reported | 22s, 33s, **7m** | - | - | not armed | - | - | - | clock | 99258 | -46.55 **-52.77** -48.97 | - | - | - |
| Bad (tuya) | Reported | 23m, 49m, **53m** | - | - | not armed | - | - | - | clock | 18782 | - | - | - | - |
| Bad Fenster (mqtt) | Reported | 7h, **12h**, 5h | - | - | not armed | - | - | - | clock | 63 | 44.23 62.97 **36.2** | - | - | 100% |
| Bad Nachtlicht (mqtt) | Reported | **2h**, 40m, 30m | - | - | not armed | - | - | - | clock | 3198 | 66.3 **45.38** 80.23 | - | - | - |
| Bad Spiegellicht (mqtt) | Reported | 10m, **11m**, 10m | - | - | not armed | - | - | - | clock | 5549 | **43.93** 46.03 47.42 | - | - | - |
| Battery 1 (esphome) | Reported | 51s, **67s**, 50s | - | - | not armed | - | - | - | clock | 182048 | - | - | - | 72% |
| Battery 2 (esphome) | Reported | **74s**, 53s, 44s | - | - | not armed | - | - | - | clock | 177903 | - | - | - | 49% |
| Battery Charge From Solar Dynamic Energy Cost (dynamic_energy_cost) | Reported | 1h, **1h**, 1h | - | - | not armed | - | - | - | clock | 7341 | - | - | - | - |
| Batwing Alocasia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Beetle Peperomia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Begonia Sinbad (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Bett Plug Left (mqtt) | Reported | **2m**, 2m, 86s | - | - | not armed | - | - | - | clock | 30970 | 110.22 **98.96** 117.88 | - | - | - |
| Bett Plug Right (mqtt) | Reported | **3m**, 89s, 2m | - | - | not armed | - | - | - | clock | 30186 | 108.12 **98.1** 116.94 | - | - | - |
| Bett Strip (mqtt) | Reported | 9m, 10m, **18m** | - | - | not armed | - | - | - | clock | 9014 | 90.16 **86.76** 119.53 | - | - | - |
| Birdseye (frigate) | Reported | 6m, 5m, **9m** | - | - | not armed | - | - | - | clock | 938 | - | - | - | - |
| BKw (tasmota) | Reported | 53s, 53s, **71s** | - | - | not armed | - | - | - | clock | 63821 | **-63.02** -62.98 -61.2 | - | - | - |
| Blue Oil Fern (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Blue Star Fern (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Blue Vanda (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Boiler (mqtt) | Reported | **57m**, 56m, 44m | - | - | not armed | - | - | - | clock | 1888 | 106.72 99.54 **89.04** | - | - | 91% |
| BookStack: Homeassistant Sync (bookstack_sync) | Reported | **2m** | - | - | not armed | - | - | - | clock | 469 | - | - | - | - |
| Brassidium orchid (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Button ZigBee (mqtt) | Reported | **5h**, 1h, 4h | - | - | not armed | - | - | - | clock | 91 | 77.38 **57.78** 86.7 | - | - | 100% |
| Canna lily (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Chinese Evergreen (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Chinese Hibiscus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Chinese Money Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Claret Hoya (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Coleus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Coleus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Coleus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Coleus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Corn Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Croton (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Cryptanthus Bivittatus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Cryptanthus Zonatus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| CUPRA Tavascan (ELECTRIC_VEHICLES) (octopus_germany) | Reported | 4m, 5m, **5m** | - | - | not armed | - | - | - | clock | 3402 | - | - | - | 54% |
| Cupra Tavascan (vag_connect) | Reported | **20h**, 9h, 16h | - | - | not armed | - | - | - | seen | 2237 | - | - | - | 54% |
| D9 Max Gen 2 (dreame_vacuum) | Reported | **6m**, 5m, 5m | - | - | not armed | - | - | - | clock | 14786 | - | - | - | - |
| Dachfenster Wintergarten Links (mqtt) | Reported | 4h, 4h, **7h** | - | - | not armed | - | - | - | clock | 50 | **86.48** 117.1 112.28 | - | - | 100% |
| Dachfenster Wintergarten Rechts (mqtt) | Reported | 4h, 4h, **6h** | - | - | not armed | - | - | - | clock | 57 | 56.56 60.99 **44.68** | - | - | 100% |
| Dendrobium (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Dendrobium Berry Oda (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Desk Paludarium Links (mqtt) | Reported | 1h, 25m, **2h** | - | - | not armed | - | - | - | clock | 1483 | 71.37 67.38 **48.52** | - | - | - |
| Desk Paludarium Turm Links (mqtt) | Muted (UNAV) | **19m**, 15m, 17m | - | - | not armed | - | - | - | clock | 746 | 48.3 57.17 **44.56** | - | - | - |
| Desk Paludarium Turm Rechts (mqtt) | Muted (UNAV) | **15m**, 15m, 11m | - | - | not armed | - | - | - | clock | 1283 | **48.88** 77.46 76.92 | - | - | - |
| Dieffenbachia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Dieffenbachia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Dieffenbachia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Ding Dong Tapo (frigate) | Reported | 39s, **2h**, 30s | - | - | not armed | - | - | - | clock | 84262 | - | - | - | - |
| Doritaenopsis orchid (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Dove Orchid (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Dracaena pinguicula (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Duncan (tuya) | Reported | **6h**, 5h, 3h | - | - | not armed | - | - | - | clock | 3656 | - | - | - | - |
| Duncan Fenster (mqtt) | Reported | 6h, **11h**, 8h | - | - | not armed | - | - | - | clock | 46 | **44.72** 108 124 | - | - | 98% |
| Duncan Lichtschalter (mqtt) | Reported | 7m, 7m, **11m** | - | - | not armed | - | - | - | clock | 9237 | **86.23** 97.28 119.08 | - | - | - |
| Dunstabzugshaube (mqtt) | Reported | 3m, **3m**, 2m | - | - | not armed | - | - | - | clock | 36096 | 62.59 62.55 **60.36** | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Elephant ear (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Elephant ear (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Elephant ear (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Emerald Gem Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| EMQX Broker (mqtt) | Reported | 33s, **40s**, 37s | - | - | not armed | - | - | - | clock | 28141 | - | - | - | - |
| Enya Schreibtisch (mqtt) | Reported | **20m**, 8m, 17m | - | - | not armed | - | - | - | clock | 7384 | 111.05 **100.3** 119.92 | - | - | - |
| Enyas Iphone (icloud3) | Reported | 52m, 59m, **59m** | - | - | not armed | - | - | - | clock | 71593 | - | - | - | - |
| esp32 c3 mini - bett nachtlicht (esphome) | Reported | 2m, **3m**, 2m | - | - | not armed | - | - | - | clock | 9154 | - | - | - | - |
| esp32 c3 mini - goe22-controll (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| esp32 c3 mini - large Paludarium (esphome) | Muted (UNAV) | 14h, **14h**, 30m | - | - | not armed | - | - | - | clock | 18175 | - | - | - | - |
| esp32 c3 mini - picture light (esphome) | Reported | **3m**, 3m, 3m | - | - | not armed | - | - | - | clock | 2429 | - | - | - | - |
| esp32 c3 mini - Treppenhaus (esphome) | Reported | 2m, 2m, **3m** | - | - | not armed | - | - | - | clock | 2541 | - | - | - | - |
| esp32 c3 zero - epever (esphome) | Reported | **2m**, 82s, 60s | - | - | not armed | - | - | - | clock | 20573 | - | - | - | - |
| esp32 c6 zero - paludarium (esphome) | Reported | 2m, 3m, **3m** | - | - | not armed | - | - | - | clock | 3038 | - | - | - | - |
| esp32 s3 zero - deye8k (esphome) | Reported | 2m, 2m, **3m** | - | - | not armed | - | - | - | clock | 8688 | **-71** -70.74 -70.98 | - | - | - |
| Esszimmer Licht (mqtt) | Reported | **2h**, 1h, 1h | - | - | not armed | - | - | - | clock | 741 | **45.7** 47.63 52.11 | - | - | - |
| Esszimmer Tür (mqtt) | Reported | **4h**, 2h, 2h | - | - | not armed | - | - | - | clock | 411 | 66.27 **56.19** 69.95 | - | - | 75% |
| Everything Presence Lite f1c0d0 (esphome) | Reported | 2h, **4h**, 2h | - | - | not armed | - | - | - | clock | 10149 | - | - | - | - |
| EZ1-M (apsystems) | Reported | 23s, **24s**, 23s | - | - | not armed | - | - | - | clock | 329835 | - | - | - | - |
| False Christmas cactus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| False Shamrock (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Felicity LiFePO4 (esphome) | Reported | 2m, **2m**, 2m | - | - | not armed | - | - | - | clock | 58083 | - | - | - | 60.5% |
| Fenster Licht Hinten ZigBee (mqtt) | Reported | **23m**, 9m, 17m | - | - | not armed | - | - | - | clock | 7316 | 108.58 **96.96** 115.58 | - | - | - |
| Fenster Licht Keller (mqtt) | Reported | 19m, 21m, **26m** | - | - | not armed | - | - | - | clock | 2655 | **72.73** 72.92 84.6 | - | - | - |
| Fenster Licht Vorne ZigBee (mqtt) | Reported | 2m, **2m**, 2m | - | - | not armed | - | - | - | clock | 29807 | 64.7 **60.77** 62.99 | - | - | - |
| Fernleaf philodendron (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Fernseher (mqtt) | Reported | 3m, 5m, **13m** | - | - | not armed | - | - | - | clock | 11675 | 69.79 64.9 **45.19** | - | - | - |
| Field maple (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Fishbone Cactus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Flamingo Lily (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Friendship Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Frigate (frigate) | Reported | **48s**, 48s, 11s | - | - | not armed | - | - | - | clock | 383138 | - | - | - | - |
| Gang Bewegung (mqtt) | Reported | **2h**, 2h, 47m | - | - | not armed | - | - | - | clock | 5629 | 152.1 **144.14** 151.2 | - | - | 50% |
| Gang Bewegung Keller Tür (mqtt) | Reported | 4h, 3h, **4h** | - | - | not armed | - | - | - | clock | 1577 | 168 164.12 **162.75** | - | - | 100% |
| Ganglicht ZigBee LED (mqtt) | Reported | 2h, **3h**, 2h | - | - | not armed | - | - | - | clock | 935 | 134.73 140.01 **132.09** | - | - | - |
| Gangsteckdose (mqtt) | Reported | 20m, **21m**, 19m | - | - | not armed | - | - | - | clock | 746 | 152.72 143.58 **114.96** | - | - | - |
| Garage Door Controller (esphome) | Reported | **3m**, 3m, 3m | - | - | not armed | - | - | - | clock | 2570 | - | - | - | - |
| Garagedoor ZigBee (mqtt) | Reported | 4h, **5h**, 4h | - | - | not armed | - | - | - | clock | 204 | **128.81** 151.11 175.12 | - | - | 59.5% |
| Garagentor (tasmota) | Reported | **2m**, 67s, 61s | - | - | not armed | - | - | - | clock | 19546 | **-74.94** -73 -73.02 | - | - | - |
| Gartenhaus Technik (mqtt) | Reported | 30m, 30m, **45m** | - | - | not armed | - | - | - | clock | 1221 | **29.43** 61.93 105.68 | - | - | - |
| Gartenhaus USB Switch Zigbee (mqtt) | Reported | 27m, 34m, **3h** | - | - | not armed | - | - | - | clock | 1043 | **84.52** 88.87 87.54 | - | - | - |
| Gefrierschrank (tasmota) | Reported | **64s**, 63s, 63s | - | - | not armed | - | - | - | clock | 25754 | -62.01 **-62.74** -62.48 | - | - | - |
| go-eCharger 252682 (goecharger_mqtt) | Reported | 9s, 8s, **10s** | - | - | not armed | - | - | - | clock | 8146967 | -65.05 **-65.96** -64.96 | - | - | - |
| go-eCharger 270862 (goecharger_mqtt) | Reported | 8s, 8s, **17s** | - | - | not armed | - | - | - | clock | 8329991 | -74.41 -73.88 **-74.53** | - | - | - |
| Golden Pothos (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Grandis (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| GW1100A (ecowitt) | Reported | 63s, 67s, **2m** | - | - | not armed | - | - | - | clock | 98513 | - | - | - | - |
| GX53 B1 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 B2 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 C1 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 C2 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 G1 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 G2 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 G3 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 G4 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 G5 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 S1 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 S2 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 SM1 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 SM2 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 SO1 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 SO2 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 SO3 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 SO4 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Gästeklo Fenster (mqtt) | Reported | 5h, **6h**, 5h | - | - | not armed | - | - | - | clock | 87 | 156 152.21 **148.42** | - | - | 100% |
| HA Percyta (ha_percyta) | Reported | **47s**, 34s, 34s | - | - | not armed | - | - | - | clock | 9735 | - | - | - | - |
| Heizraum Lüfter Abluft (mqtt) | Reported | 9m, 9m, **14m** | - | - | not armed | - | - | - | clock | 6962 | 107.19 97.26 **88.89** | - | - | - |
| Heizraum Lüfter Zuluft (mqtt) | Reported | 6m, 7m, **7m** | - | - | not armed | - | - | - | clock | 9074 | **50.03** 50.95 52.92 | - | - | - |
| Heizraum Wasser Sensor ZigBee (mqtt) | Reported | **12h**, 8h, 2h | - | - | not armed | - | - | - | clock | 38 | 105.08 98.18 **92.29** | - | - | 100% |
| Heizung (mqtt) | Reported | 12m, **19m**, 10m | - | - | not armed | - | - | - | clock | 14198 | 166.05 162.97 **160.11** | - | - | - |
| Heizungsverteiler EG (mqtt) | Reported | **47s**, 33s, 31s | - | - | not armed | - | - | - | clock | 33596 | 115.95 **106.74** 114.24 | - | - | - |
| Heizungsverteiler OG (mqtt) | Reported | **1h**, 1h, 51m | - | - | not armed | - | - | - | clock | 999 | **88.22** 88.56 88.6 | - | - | - |
| Herd CT Klemme Zigbee (mqtt) | Reported | 69s, **73s**, 65s | - | - | not armed | - | - | - | clock | 34041 | **20.79** 31.09 23.38 | - | - | - |
| Hobbyraum kleines Fenster (mqtt) | Reported | 9h, **12h**, 7h | - | - | not armed | - | - | - | clock | 19 | **120.8** 128 128 | - | - | 100% |
| Hobbyraum Technik (mqtt) | Reported | **45m**, 18m, 22m | - | - | not armed | - | - | - | clock | 3057 | 108.71 **95.5** 112.07 | - | - | - |
| HomeAssistant (beszel_api) | Reported | 63s, **2m**, 74s | - | - | not armed | - | - | - | clock | 46880 | - | - | - | - |
| Hooker’s Pitcher Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Hoya (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Hoya fitchii (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| iCloud3 Integration (icloud3) | Reported | **45m**, 44m, 44m | - | - | not armed | - | - | - | clock | 67156 | - | - | - | - |
| Internet & Server (tasmota) | Reported | 62s, **4m**, 62s | - | - | not armed | - | - | - | clock | 23111 | -60.02 **-61.56** -61 | - | - | - |
| Inverter (solarman) | Reported | 35s, **40s**, 35s | - | - | not armed | - | - | - | clock | 5510958 | - | - | - | 89% |
| Jewel alocasia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Jewel alocasia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Kaffeemaschine Philips (tasmota) | Reported | **66s**, 65s, 61s | - | - | not armed | - | - | - | clock | 26187 | -51.71 -52.79 **-80.37** | - | - | - |
| Kaffeemaschine Solis (tasmota) | Reported | 62s, **62s**, 62s | - | - | not armed | - | - | - | clock | 27370 | -58.77 -57.62 **-60.09** | - | - | - |
| Kallax Plant Light Zigbee (mqtt) | Reported | 28m, 23m, **37m** | - | - | not armed | - | - | - | clock | 1205 | **57.06** 82.32 114.89 | - | - | - |
| Keller Tapo (frigate) | Reported | **39s**, 34s, 30s | - | - | not armed | - | - | - | clock | 83941 | - | - | - | - |
| Kinderbad (tuya) | Reported | 52m, **56m**, 55m | - | - | not armed | - | - | - | clock | 16230 | - | - | - | - |
| Kinderbad Fenster (mqtt) | Reported | **4h**, 3h, 2h | - | - | not armed | - | - | - | clock | 108 | 65.04 47.3 **10.03** | - | - | 100% |
| Kirkii Silver Blue (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Küche (tuya) | Reported | **22m**, 17m, 16m | - | - | not armed | - | - | - | clock | 23258 | - | - | - | - |
| Küche Wasser Sensor ZigBee (mqtt) | Reported | 6h, **6h**, 2h | - | - | not armed | - | - | - | clock | 49 | 65.54 60.57 **60.19** | - | - | 100% |
| Kühlschrank Draußen (tasmota) | Reported | 66s, **2m**, 63s | - | - | not armed | - | - | - | clock | 25628 | **-68.13** -67.88 -67.94 | - | - | - |
| Kühlschrank Drinnen (tasmota) | Reported | 4m, 4m, **5m** | - | - | not armed | - | - | - | clock | 31616 | -77.11 -77.72 **-82.22** | - | - | - |
| L10s Ultra Gen 3 (dreame_vacuum) | Reported | 6m, 5m, **9m** | - | - | not armed | - | - | - | clock | 11455 | - | - | - | - |
| Laceleaf Japanese Maple (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Lacy Rabbit's Foot Fern (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| LED Strip Local (tuya_local) | Reported | 37s, 36s, **45s** | - | - | not armed | - | - | - | clock | 8949 | - | - | - | - |
| LENOVO Lenovo TB-J606F (esphome) | Reported | 2m, **3m**, 2m | - | - | not armed | - | - | - | clock | 15235 | - | - | - | 41% |
| Mesh_24EB (cudy_router) | Reported | 2m, **2m**, 2m | - | - | not armed | - | - | - | clock | 37343 | - | - | - | - |
| Mesh_69F2 (cudy_router) | Reported | 3m, 3m, **3m** | - | - | not armed | - | - | - | clock | 17561 | - | - | - | - |
| MG MG4 ELECTRIC LSJWH4097RN105299 (mqtt) | Reported | 12h, **1 day**, 2m | - | - | not armed | - | - | - | clock | 2725 | - | - | - | 64.3% |
| Mikrowelle (mqtt) | Reported | 7m, **16m**, 7m | - | - | not armed | - | - | - | clock | 16096 | 120.31 127.39 **117.95** | - | - | - |
| Mistletoe Cactus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Money Tree (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Monstera (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Moth orchid (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Mother-in-law’s tongue (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Musa Dwarf Cavendish (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Müllsteckdose (mqtt) | Reported | 3h, 2h, **4h** | - | - | not armed | - | - | - | clock | 1401 | 101.05 74.87 **73.56** | - | - | - |
| Neoregelia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Nous Chair Sensor ZigBee (mqtt) | Reported | 4h, **8h**, 4h | - | - | not armed | - | - | - | clock | 27 | **113.38** 118.72 132 | - | - | 87% |
| O2 Router (mqtt) | Reported | 30s, 30s, **37s** | - | - | not armed | - | - | - | clock | 38293 | **243.97** 244 244 | - | - | - |
| Oncidium Tiny Twinkle 'Fragrance Fantasy' (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Orangina (tuya_local) | Reported | 39s, 36s, **3m** | - | - | not armed | - | - | - | clock | 9075 | - | - | - | - |
| Parlor Palm (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Phalenopsis 'Dora Blue' (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Phalenopsis Biondora (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Phalenopsis Hornglin Vicky 'variegata' (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Phalenopsis Odorion (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Phalenopsis Schilleriana x sib 'Prince' (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Philodendron (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Philodendron (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Philodendron (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Philodendron billietiae (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Philodendron campii (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Philodendron gigas (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Philodendron plowmanii (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Philodendron Subhastatum (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Pink Quill (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Pink Vanda (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Pitcher Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1180 | - | - | - | - |
| Pitcher Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1119 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1180 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1180 | - | - | - | - |
| Plant Tent (mqtt) | Reported | **20m**, 13m, 10m | - | - | not armed | - | - | - | clock | 9817 | 110.06 **98.84** 112.21 | - | - | - |
| Plant Tent Fan (mqtt) | Reported | **2h**, 31m, 47m | - | - | not armed | - | - | - | clock | 1018 | 104.03 **91.88** 112.48 | - | - | - |
| Polka Dot Begonia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Polka dot begonia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Polka Dot Begonia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Ponytail Palm (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Pool Pumpe (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pool Temperature ZigBee (mqtt) | Reported | 1h, 1h, **1h** | - | - | not armed | - | - | - | clock | 232 | **84.5** 90.67 91.7 | - | - | 36% |
| Poolregenwasserpumpe (tuya_local) | Reported | 35s, 38s, **56s** | - | - | not armed | - | - | - | clock | 27546 | - | - | - | - |
| Porcelain Flower (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1363 | - | - | - | - |
| Rain Sun Flower (mqtt) | Reported | 3m, 14m, **5h** | - | - | not armed | - | - | - | clock | 11442 | 112.86 **100.1** 119.25 | - | - | 90% |
| RaspberryPi (beszel_api) | Reported | 63s, **2m**, 74s | - | - | not armed | - | - | - | clock | 37504 | - | - | - | - |
| Raven ZZ (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Red Bristle Philodendron (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Regal_Planzen (mqtt) | Reported | 40m, **59m**, 40m | - | - | not armed | - | - | - | clock | 16857 | - | - | - | - |
| Regenwasserpumpe (tasmota) | Reported | 62s, **63s**, 62s | - | - | not armed | - | - | - | clock | 45688 | **-67.47** -63.14 -59.91 | - | - | - |
| Renault Zoe (renault) | Reported | 12m, 8m, **12m** | - | - | not armed | - | - | - | clock | 5326 | - | - | - | 95% |
| Rex Begonia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Rice cactus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| rp2040-paludarium (esphome) | Muted (UNAV) | 14h, **14h**, 2m | - | - | not armed | - | - | - | clock | 4141 | - | - | - | - |
| Rubber Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Rubber Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Rubber Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| S3 Zero - Kallax Licht (esphome) | Reported | **3m**, 3m, 3m | - | - | not armed | - | - | - | clock | 2494 | - | - | - | - |
| s3-zero-lichtschranke (esphome) | Reported | **3m**, 3m, 2m | - | - | not armed | - | - | - | clock | 3602 | - | - | - | - |
| Sago Palm (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Samurai dwarf (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Samurai dwarf (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1119 | - | - | - | - |
| Satin Pothos (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Sauger (tasmota) | Reported | 67s, **2m**, 62s | - | - | not armed | - | - | - | clock | 88012 | -67.99 -71.81 **-71.98** | - | - | - |
| scb (kostal_plenticore) | Reported | 15s, **19s**, 14s | - | - | not armed | - | - | - | clock | 393806 | - | - | - | - |
| Schlafzimmer Fenster (mqtt) | Reported | 4h, **4h**, 4h | - | - | not armed | - | - | - | clock | 79 | 92.06 88.83 **88.18** | - | - | 81% |
| Schlafzimmer Treppenbeleuchtung ZigBee (mqtt) | Reported | 14m, **20m**, 19m | - | - | not armed | - | - | - | clock | 7067 | 93.03 85.26 **44.47** | - | - | - |
| Schreibtisch Links (mqtt) | Reported | 74s, **2m**, 2m | - | - | not armed | - | - | - | clock | 33136 | **50.7** 58.97 54.83 | - | - | - |
| Schreibtisch Links Power Strip (mqtt) | Reported | 44m, 30m, **1h** | - | - | not armed | - | - | - | clock | 1003 | **47.93** 61.23 95.78 | - | - | - |
| Schreibtisch Rechts (mqtt) | Reported | 2m, **2m**, 2m | - | - | not armed | - | - | - | clock | 29928 | 40.48 **29.27** 40.01 | - | - | - |
| Schreibtisch Rechts Power Strip (mqtt) | Reported | 34m, 30m, **45m** | - | - | not armed | - | - | - | clock | 1267 | **14.09** 34.35 37.29 | - | - | - |
| Scindapsus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Sensation peace lily (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Server Plug (mqtt) | Reported | 15m, 13m, **20m** | - | - | not armed | - | - | - | clock | 4762 | 240 240 **240** | - | - | - |
| Shawn (sunseeker) | Reported | **9h**, 9h, 8h | - | - | not armed | - | - | - | clock | 465 | - | - | - | 92% |
| Silver Squill (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Silver Squill (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Smart Meter (mqtt) | Reported | 14s, **14s**, 11s | - | - | not armed | - | - | - | clock | 56290 | - | - | - | - |
| Smart Valve controller (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Snake plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Snake plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Snake plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Snake Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Snake plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Snake plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Solar Forecast Energy AI (solar_forecast_eai) | Reported | **32s**, 31s, 31s | - | - | not armed | - | - | - | clock | 512148 | - | - | - | - |
| Solar Forecast GPM (grid_price_monitor) | Reported | 5m, **5m**, 5m | - | - | not armed | - | - | - | clock | 12235 | - | - | - | - |
| Solar Forecast ML (solar_forecast_ml) | Reported | **32s**, 30s, 31s | - | - | not armed | - | - | - | clock | 134983 | - | - | - | - |
| Solar Forecast STATS (sfml_stats) | Reported | **20s**, 18s, 19s | - | - | not armed | - | - | - | clock | 62877 | - | - | - | - |
| Solar To Home Dynamic Energy Cost (dynamic_energy_cost) | Reported | 1h, **1h**, 1h | - | - | not armed | - | - | - | clock | 47523 | - | - | - | - |
| Soundmaster NR850 (infrared_remotes) | Muted (FRZ) | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Spider Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Spider Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Spülmaschine (ha_washdata) | Reported | 15s, 15s, **30s** | - | - | not armed | - | - | - | clock | 251297 | - | - | - | - |
| Spülmaschine (tasmota) | Reported | 14s, 15s, **3m** | - | - | not armed | - | - | - | clock | 148396 | -61 -61 **-61** | - | - | - |
| Staghorn Fern (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Staghorn Fern (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Staghorn Fern (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Stephans Iphone (icloud3) | Reported | 54m, **58m**, 53m | - | - | not armed | - | - | - | clock | 24007 | - | - | - | - |
| Strimmer (esphome) | Reported | 41m, **43m**, 32m | - | - | not armed | - | - | - | clock | 2362 | - | - | - | - |
| String of Hearts (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| String of Pearls (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Striped Begonia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Striped Begonia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Sun Changing begonia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Sunlight Intensity (sunlight_intensity) | Reported | 6m, **10m**, 9m | - | - | not armed | - | - | - | clock | 3744 | - | - | - | - |
| T&H Bad ZigBee (mqtt) | Reported | 1h, 1h, **1h** | - | - | not armed | - | - | - | clock | 963 | 91.98 91.36 **89.02** | - | - | 100% |
| T&H Duncan Zigbee (mqtt) | Reported | 1h, **1h**, 1h | - | - | not armed | - | - | - | clock | 499 | 67.18 103.36 **55.51** | - | - | 100% |
| T&H Garage Gefrierschrank ZigBee (mqtt) | Reported | **15m**, 15m, 15m | - | - | not armed | - | - | - | clock | 888 | - | - | - | 100% |
| T&H Garage ZigBee (mqtt) | Reported | 2h, **3h**, 1h | - | - | not armed | - | - | - | clock | 224 | **130.05** 164.16 173.35 | - | - | 38% |
| T&H Gefrierschrank Keller ZigBee (mqtt) | Reported | **55m**, 55m, 55m | - | - | not armed | - | - | - | clock | 450 | 104.54 95.09 **82.13** | - | - | 100% |
| T&H Gästeklo Zigbee (mqtt) | Reported | 1h, **3h**, 2h | - | - | not armed | - | - | - | clock | 394 | 240 240 **240** | - | - | 100% |
| T&H Hobbyraum ZigBee (mqtt) | Reported | 2h, 1h, **5h** | - | - | not armed | - | - | - | clock | 277 | **74.26** 85.19 113.67 | - | - | 100% |
| T&H Kinderbad Zigbee (mqtt) | Reported | **1h**, 1h, 1h | - | - | not armed | - | - | - | clock | 552 | 64.79 **39.93** 69.32 | - | - | 100% |
| T&H Kostal Zigbee (mqtt) | Reported | **30m**, 30m, 30m | - | - | not armed | - | - | - | clock | 497 | 240 240 **240** | - | - | 100% |
| T&H Kühlschrank Draußen ZigBee (mqtt) | Reported | 38m, 35m, **43m** | - | - | not armed | - | - | - | clock | 570 | **63.02** 72 72.17 | - | - | 43.5% |
| T&H Kühlschrank Drinnen ZigBee (mqtt) | Reported | **47m**, 33m, 45m | - | - | not armed | - | - | - | clock | 506 | **48.07** 49.86 51.94 | - | - | 87% |
| T&H Kühlschrank Keller ZigBee (mqtt) | Reported | 27m, 18m, **28m** | - | - | not armed | - | - | - | clock | 1368 | **75.4** 77.07 85.65 | - | - | 100% |
| T&H Terra LO (mqtt) | Reported | **30m**, 30m, 30m | - | - | not armed | - | - | - | clock | 676 | **88.77** 92.95 125.66 | - | - | 100% |
| T&H Terra LU (mqtt) | Reported | 30m, 30m, **30m** | - | - | not armed | - | - | - | clock | 522 | 88.01 **82.9** 120.08 | - | - | 100% |
| T&H Terra RO (mqtt) | Reported | 30m, 30m, **30m** | - | - | not armed | - | - | - | clock | 588 | 82.92 **77.78** 120.99 | - | - | 100% |
| T&H Terra RU (mqtt) | Reported | 30m, 30m, **30m** | - | - | not armed | - | - | - | clock | 520 | **61.05** 103.69 128 | - | - | 100% |
| T&H Waschküche ZigBee (mqtt) | Reported | 58m, 52m, **1h** | - | - | not armed | - | - | - | clock | 496 | 29.28 16.88 **11.98** | - | - | 100% |
| T&H Weinkeller ZigBee (mqtt) | Reported | **3h**, 2h, 2h | - | - | not armed | - | - | - | clock | 172 | 167.97 164.04 **160.57** | - | - | 56% |
| Tavascan (tibber) | Reported | **3m**, 2m, 3m | - | - | not armed | - | - | - | clock | 23415 | - | - | - | 54% |
| Terrarium Controller (mqtt) | Reported | 28m, 30m, **40m** | - | - | not armed | - | - | - | clock | 1841 | 41.6 39.15 **34.91** | - | - | - |
| Terrasse Tapo (frigate) | Reported | 39s, **2h**, 16s | - | - | not armed | - | - | - | clock | 84082 | - | - | - | - |
| Tibber Pulse+Bridge (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Tibber Pulse+Bridge \[local push\] (tibber_local) | Muted (BAT) | 41s, **43s**, 42s | - | - | not armed | - | - | - | clock | 1666188 | - | - | - | **0%** |
| Treppe LED Lichterkette Zigbee (mqtt) | Reported | 15m, **18m**, 8m | - | - | not armed | - | - | - | clock | 6302 | 192.17 195.99 **192.01** | - | - | - |
| Treppenhaus (mqtt) | Reported | 55m, 55m, **2h** | - | - | not armed | - | - | - | clock | 4348 | 91.7 **88.11** 88.2 | - | - | 100% |
| Trockner & Waschmaschine Button (mqtt) | Reported | 8h, **8h**, 4h | - | - | not armed | - | - | - | clock | 38 | 167.99 **164** 164.05 | - | - | 100% |
| Trockner (ha_washdata) | Reported | 22s, **23s**, 18s | - | - | not armed | - | - | - | clock | 146308 | - | - | - | - |
| Trockner (tasmota) | Reported | 21s, **38s**, 18s | - | - | not armed | - | - | - | clock | 94695 | -57.45 **-57.98** -57.84 | - | - | - |
| Ugreen Nas (beszel_api) | Reported | 63s, **2m**, 74s | - | - | not armed | - | - | - | clock | 89072 | - | - | - | - |
| Umbrella Tree (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Ups0 (nut) | Reported | 9m, 12m, **12m** | - | - | not armed | - | - | - | clock | 22610 | - | - | - | 100% |
| US2000 (nut) | Reported | 48m, 48m, **56m** | - | - | not armed | - | - | - | clock | 1192 | - | - | - | 100% |
| Vanilla Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Vanilla Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Variegated Giant Pothos (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Variegated ivy (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Variegated lance leaf pothos (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Variegated Peace Lily (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Velux WLR 160 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Velvet Cardboard Anthurium (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Velvet Leaf Philodendron (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Waschküche Fenster (mqtt) | Reported | **6h**, 4h, 4h | - | - | not armed | - | - | - | clock | 44 | 168.02 164.04 **160.1** | - | - | 100% |
| Waschmaschine (ha_washdata) | Reported | 20s, **23s**, 19s | - | - | not armed | - | - | - | clock | 173429 | - | - | - | - |
| Waschmaschine (tasmota) | Reported | 19s, **23s**, 21s | - | - | not armed | - | - | - | clock | 98073 | -58.94 -59 **-59** | - | - | - |
| Watermeter (homewizard) | Reported | 43s, 41s, **44s** | - | - | not armed | - | - | - | clock | 112372 | - | - | - | - |
| Weeping Fig (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1241 | - | - | - | - |
| Weihnachtsbaum ZigBee (mqtt) | Reported | 14m, **17m**, 11m | - | - | not armed | - | - | - | clock | 14742 | 86.78 92.71 **66.28** | - | - | - |
| Whale fin snake plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| White IR Sender (mqtt) | Reported | 11h, **16h**, 8h | - | - | not armed | - | - | - | clock | 38 | **52.01** 72 132 | - | - | 100% |
| Wintergarten Plant Light (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Wintergarten Tür (mqtt) | Reported | **4h**, 4h, 2h | - | - | not armed | - | - | - | clock | 213 | 69.49 60.11 **53.76** | - | - | 100% |
| Wohnzimmer (tuya) | Reported | **21m**, 18m, 18m | - | - | not armed | - | - | - | clock | 23192 | - | - | - | - |
| Wohnzimmer Pflanzenlampe (mqtt) | Reported | 20m, **33m**, 16m | - | - | not armed | - | - | - | clock | 2825 | 60.63 **56.61** 64.12 | - | - | - |
| ZbDongel M21 Router Garage (mqtt) | Reported | **8h**, 6h, 4h | - | - | not armed | - | - | - | clock | 137 | **131.32** 156.21 171.14 | - | - | - |
| ZbDongel M21 Router Gartenhaus (mqtt) | Reported | 1h, 1h, **3h** | - | - | not armed | - | - | - | clock | 273 | **84.55** 88.78 93.96 | - | - | - |
| Zirkulationspumpe ZigBee (mqtt) | Reported | 12m, **14m**, 9m | - | - | not armed | - | - | - | clock | 5424 | 66.44 70.26 **48.55** | - | - | - |
| Zz Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |
| Zz Zenzi (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1302 | - | - | - | - |

347 watched devices.
