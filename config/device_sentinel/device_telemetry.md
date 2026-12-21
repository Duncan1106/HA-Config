# Device Sentinel v0.31.12 Learned Statistics

Written 22 December 2026 at 00:00 (manual)

How to read this file: [The Diagnostic Reports](https://github.com/TheThinkingHome/device_sentinel/wiki/The-Diagnostic-Reports) on the Device Sentinel wiki.

All series read newest first. SIGNAL is each device's daily low, its time-weighted 5th percentile, over the last 30 days. A bad day, one whose low fell below that day's bad-day line, is ~~struck~~; the lowest day is **bold**; a rail-only day shows as a dash. ITS NORMAL and BAD-DAY LINE are today's, the figures the dashboard shows on the device's page: a link is weak on a day its low falls below the bad-day line. A warning sign at the front of the cell marks a device that spoke for three days and said nothing but the rail fill value: a stuck reading that shows as perfect signal and is the opposite, a near-certain fault worth a power cycle or a re-bind. BAT LEVEL is the daily battery level, with any reading at or below the low threshold **bold**. excl means signal-muted: still recorded, not judged.

STATUS is Reported (judged for everything) or Muted with the reason in parentheses: GLB global (all judgment off), BAT battery, SIG signal, FRZ freeze, UNAV unavailable. GLB shows alone; the section reasons combine, Muted (BAT, FRZ). A muted device keeps recording; muting suppresses judgment, not observation.

Rule: a device's freeze window is the shorter of two rhythms, plus the grace margin. TRIMMED is the **Trimmed Maximum**: of the last 14 days' longest gaps, the top 1 are ~~set aside~~ and the longest of the rest is the rhythm. k=1 once a device has 7 daily maxima; below that nothing is trimmed and the window basis is the plain maximum (too few samples to tell an outlier from the rhythm).

LOG-NORMAL is the **Log-Normal Percentile**: from a device's 28th day, over up to its last 42, it works on the logarithm of each day's longest gap, sets aside every day more than 2.5 spreads above or below the mean, again until none is, and takes the mean of the rest plus 1.2816 spreads, the 90th-percentile day; the spread never reads below 0.15. A firmware update, a battery change or a re-pair starts its days again. RULE IN USE names the shorter, with the days it read; WINDOW is the wait judgment uses. DAYS READ / SET ASIDE and TYPICAL / SPREAD are the Log-Normal Percentile's working: TYPICAL is the device's usual longest gap and SPREAD how far its days scatter around it, as a share.

From Dec 21 16:05: 0 device(s) waited on the Trimmed Maximum and 0 on the Log-Normal Percentile at the fold; 0 frozen listing(s) were made under the Log-Normal Percentile, 0 of them by a device that spoke again before the Trimmed Maximum would have listed it.

Tunables: grace 300 s, storm 15 devices/2 s (exempt at 10/h), taint debounce 10 min + 10% of window, arming floor 7 days, judge on 14 days, keep 180 days.

## Devices With a Fault (27)

As of 22 December 2026 at 00:00. Every device with a fault, grouped by family. A duration is how long the fault had lasted when this was written. The tag is the problem list state: open, acknowledged (silenced from notifications, still shown here), or removed from the list by hand while the fault persists.

### Freeze

- **Ankleidezimmer Pflanzenlampe** (unavailable) for 1 day 4h [○ open]
- **esp32 c3 mini - goe22-controll** (never_reported) for 22h [○ open]
- **GX53 B1** (never_reported) for 22h [○ open]
- **GX53 B2** (never_reported) for 22h [○ open]
- **GX53 C1** (never_reported) for 22h [○ open]
- **GX53 C2** (never_reported) for 22h [○ open]
- **GX53 G1** (never_reported) for 22h [○ open]
- **GX53 G2** (never_reported) for 22h [○ open]
- **GX53 G3** (never_reported) for 22h [○ open]
- **GX53 G4** (never_reported) for 22h [○ open]
- **GX53 G5** (never_reported) for 22h [○ open]
- **GX53 S1** (never_reported) for 22h [○ open]
- **GX53 S2** (never_reported) for 22h [○ open]
- **GX53 SM1** (never_reported) for 22h [○ open]
- **GX53 SM2** (never_reported) for 22h [○ open]
- **GX53 SO1** (never_reported) for 22h [○ open]
- **GX53 SO2** (never_reported) for 22h [○ open]
- **GX53 SO3** (never_reported) for 22h [○ open]
- **GX53 SO4** (never_reported) for 22h [○ open]
- **Pool Pumpe** (never_reported) for 22h [○ open]
- **Smart Valve controller** (never_reported) for 22h [○ open]
- **Tibber Pulse+Bridge** (never_reported) for 22h [○ open]
- **Velux WLR 160** (never_reported) for 22h [○ open]
- **Wintergarten Plant Light** (never_reported) for 22h [○ open]

### Battery

- **Battery 1** (9%) for 3h [○ open]
- **Battery 2** (2%) for 5h [○ open]
- **Felicity LiFePO4** (5.5%) for 4h [○ open]

## Learned Statistics

| DEVICE (INTEGRATION) | STATUS | GAPS (K=1) | TRIMMED | LOG-NORMAL | RULE IN USE | WINDOW | DAYS READ / SET ASIDE | TYPICAL / SPREAD | CLOCK | EVENTS | SIGNAL | ITS NORMAL | BAD-DAY LINE | BAT LEVEL (floors alkaline 10% / lithium 20% / rechargeable 20%) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| AC Din Rail Switch (tuya_local) | Reported | 39s, 41s, **47s** | - | - | not armed | - | - | - | clock | 16194 | - | - | - | - |
| Aeotec Repeater 2 (mqtt) | Reported | 2h, 1h, **4h** | - | - | not armed | - | - | - | clock | 448 | 113.48 **102.76** 120.22 | - | - | - |
| Alii Fig (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Alocasia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Alocasia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Alocasia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Alocasia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Alocasia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Alocasia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Alocasia boyceana (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Alocasia Dragons Breath (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Alocasia scalprum (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Aloe Vera (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Aloe Vera (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Amazonian Zebra Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Angel wings (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Angel wings (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Ankleidezimmer Pflanzenlampe (mqtt) | Reported | 8m, **17m** | - | - | not armed | - | - | - | clock | 4014 | **92.98** 107.01 | - | - | - |
| Aqara Vibration & Gilt Sensor (mqtt) | Reported | 1h, 2h, **2h** | - | - | not armed | - | - | - | clock | 493 | 36.58 **20.99** 40.53 | - | - | 50% |
| Arrowhead plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1084 | - | - | - | - |
| Arrowhead plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Autos Tapo (frigate) | Reported | **39s**, 34s, 11s | - | - | not armed | - | - | - | clock | 76597 | - | - | - | - |
| Backofen (tasmota) | Reported | 22s, 33s, **7m** | - | - | not armed | - | - | - | clock | 89546 | -46.55 **-52.77** -48.97 | - | - | - |
| Bad (tuya) | Reported | 23m, 49m, **53m** | - | - | not armed | - | - | - | clock | 15413 | - | - | - | - |
| Bad Fenster (mqtt) | Reported | 7h, **12h**, 5h | - | - | not armed | - | - | - | clock | 58 | 44.23 62.97 **36.2** | - | - | 100% |
| Bad Nachtlicht (mqtt) | Reported | **2h**, 40m, 30m | - | - | not armed | - | - | - | clock | 3050 | 66.3 **45.38** 80.23 | - | - | - |
| Bad Spiegellicht (mqtt) | Reported | 10m, **11m**, 10m | - | - | not armed | - | - | - | clock | 5012 | **43.93** 46.03 47.42 | - | - | - |
| Battery 1 (esphome) | Reported | 51s, **67s**, 50s | - | - | not armed | - | - | - | clock | 166460 | - | - | - | **9%** |
| Battery 2 (esphome) | Reported | **74s**, 53s, 44s | - | - | not armed | - | - | - | clock | 162528 | - | - | - | **2%** |
| Battery Charge From Solar Dynamic Energy Cost (dynamic_energy_cost) | Reported | 1h, **1h**, 1h | - | - | not armed | - | - | - | clock | 7325 | - | - | - | - |
| Batwing Alocasia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Beetle Peperomia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Begonia Sinbad (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Bett Plug Left (mqtt) | Reported | **2m**, 2m, 86s | - | - | not armed | - | - | - | clock | 28201 | 110.22 **98.96** 117.88 | - | - | - |
| Bett Plug Right (mqtt) | Reported | **3m**, 89s, 2m | - | - | not armed | - | - | - | clock | 27338 | 108.12 **98.1** 116.94 | - | - | - |
| Bett Strip (mqtt) | Reported | 9m, 10m, **18m** | - | - | not armed | - | - | - | clock | 8290 | 90.16 **86.76** 119.53 | - | - | - |
| Birdseye (frigate) | Reported | 6m, 5m, **9m** | - | - | not armed | - | - | - | clock | 842 | - | - | - | - |
| BKw (tasmota) | Reported | 53s, 53s, **71s** | - | - | not armed | - | - | - | clock | 58061 | **-63.02** -62.98 -61.2 | - | - | - |
| Blue Oil Fern (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Blue Star Fern (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Blue Vanda (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Boiler (mqtt) | Reported | **57m**, 56m, 44m | - | - | not armed | - | - | - | clock | 1705 | 106.72 99.54 **89.04** | - | - | 91% |
| BookStack: Homeassistant Sync (bookstack_sync) | Reported | **2m** | - | - | not armed | - | - | - | clock | 469 | - | - | - | - |
| Brassidium orchid (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Button ZigBee (mqtt) | Reported | **5h**, 1h, 4h | - | - | not armed | - | - | - | clock | 81 | 77.38 **57.78** 86.7 | - | - | 100% |
| Canna lily (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Chinese Evergreen (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Chinese Hibiscus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Chinese Money Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Claret Hoya (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Coleus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Coleus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Coleus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Coleus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Corn Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Croton (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Cryptanthus Bivittatus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Cryptanthus Zonatus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| CUPRA Tavascan (ELECTRIC_VEHICLES) (octopus_germany) | Reported | 4m, 5m, **5m** | - | - | not armed | - | - | - | clock | 3054 | - | - | - | 54% |
| Cupra Tavascan (vag_connect) | Reported | **20h**, 9h, 16h | - | - | not armed | - | - | - | seen | 2085 | - | - | - | 56% |
| D9 Max Gen 2 (dreame_vacuum) | Reported | **6m**, 5m, 5m | - | - | not armed | - | - | - | clock | 14374 | - | - | - | - |
| Dachfenster Wintergarten Links (mqtt) | Reported | 4h, 4h, **7h** | - | - | not armed | - | - | - | clock | 47 | **86.48** 117.1 112.28 | - | - | 100% |
| Dachfenster Wintergarten Rechts (mqtt) | Reported | 4h, 4h, **6h** | - | - | not armed | - | - | - | clock | 53 | 56.56 60.99 **44.68** | - | - | 100% |
| Dendrobium (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Dendrobium Berry Oda (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Desk Paludarium Links (mqtt) | Reported | 1h, 25m, **2h** | - | - | not armed | - | - | - | clock | 1392 | 71.37 67.38 **48.52** | - | - | - |
| Desk Paludarium Turm Links (mqtt) | Muted (UNAV) | **19m**, 15m, 17m | - | - | not armed | - | - | - | clock | 746 | 48.3 57.17 **44.56** | - | - | - |
| Desk Paludarium Turm Rechts (mqtt) | Muted (UNAV) | **15m**, 15m, 11m | - | - | not armed | - | - | - | clock | 1283 | **48.88** 77.46 76.92 | - | - | - |
| Dieffenbachia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Dieffenbachia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Dieffenbachia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Ding Dong Tapo (frigate) | Reported | 39s, **2h**, 30s | - | - | not armed | - | - | - | clock | 75474 | - | - | - | - |
| Doritaenopsis orchid (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Dove Orchid (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Dracaena pinguicula (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Duncan (tuya) | Reported | **6h**, 5h, 3h | - | - | not armed | - | - | - | clock | 2577 | - | - | - | - |
| Duncan Fenster (mqtt) | Reported | 6h, **11h**, 8h | - | - | not armed | - | - | - | clock | 45 | **44.72** 108 124 | - | - | 98% |
| Duncan Lichtschalter (mqtt) | Reported | 7m, 7m, **11m** | - | - | not armed | - | - | - | clock | 8603 | **86.23** 97.28 119.08 | - | - | - |
| Dunstabzugshaube (mqtt) | Reported | 3m, **3m**, 2m | - | - | not armed | - | - | - | clock | 32324 | 62.59 62.55 **60.36** | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Elephant ear (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Elephant ear (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Elephant ear (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Emerald Gem Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| EMQX Broker (mqtt) | Reported | 33s, **40s**, 37s | - | - | not armed | - | - | - | clock | 25261 | - | - | - | - |
| Enya Schreibtisch (mqtt) | Reported | **20m**, 8m, 17m | - | - | not armed | - | - | - | clock | 6890 | 111.05 **100.3** 119.92 | - | - | - |
| Enyas Iphone (icloud3) | Reported | 52m, 59m, **59m** | - | - | not armed | - | - | - | clock | 69496 | - | - | - | - |
| esp32 c3 mini - bett nachtlicht (esphome) | Reported | 2m, **3m**, 2m | - | - | not armed | - | - | - | clock | 7701 | - | - | - | - |
| esp32 c3 mini - goe22-controll (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| esp32 c3 mini - large Paludarium (esphome) | Muted (UNAV) | 14h, **14h**, 30m | - | - | not armed | - | - | - | clock | 17971 | - | - | - | - |
| esp32 c3 mini - picture light (esphome) | Reported | **3m**, 3m, 3m | - | - | not armed | - | - | - | clock | 2189 | - | - | - | - |
| esp32 c3 mini - Treppenhaus (esphome) | Reported | 2m, 2m, **3m** | - | - | not armed | - | - | - | clock | 2296 | - | - | - | - |
| esp32 c3 zero - epever (esphome) | Reported | **2m**, 82s, 60s | - | - | not armed | - | - | - | clock | 18322 | - | - | - | - |
| esp32 c6 zero - paludarium (esphome) | Reported | 2m, 3m, **3m** | - | - | not armed | - | - | - | clock | 2751 | - | - | - | - |
| esp32 s3 zero - deye8k (esphome) | Reported | 2m, 2m, **3m** | - | - | not armed | - | - | - | clock | 7722 | **-71** -70.74 -70.98 | - | - | - |
| Esszimmer Licht (mqtt) | Reported | **2h**, 1h, 1h | - | - | not armed | - | - | - | clock | 680 | **45.7** 47.63 52.11 | - | - | - |
| Esszimmer Tür (mqtt) | Reported | **4h**, 2h, 2h | - | - | not armed | - | - | - | clock | 395 | 66.27 **56.19** 69.95 | - | - | 75% |
| Everything Presence Lite f1c0d0 (esphome) | Reported | 2h, **4h**, 2h | - | - | not armed | - | - | - | clock | 9320 | - | - | - | - |
| EZ1-M (apsystems) | Reported | 23s, **24s**, 23s | - | - | not armed | - | - | - | clock | 295590 | - | - | - | - |
| False Christmas cactus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| False Shamrock (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Felicity LiFePO4 (esphome) | Reported | 2m, **2m**, 2m | - | - | not armed | - | - | - | clock | 53496 | - | - | - | **5.5%** |
| Fenster Licht Hinten ZigBee (mqtt) | Reported | **23m**, 9m, 17m | - | - | not armed | - | - | - | clock | 6816 | 108.58 **96.96** 115.58 | - | - | - |
| Fenster Licht Keller (mqtt) | Reported | 19m, 21m, **26m** | - | - | not armed | - | - | - | clock | 2433 | **72.73** 72.92 84.6 | - | - | - |
| Fenster Licht Vorne ZigBee (mqtt) | Reported | 2m, **2m**, 2m | - | - | not armed | - | - | - | clock | 26129 | 64.7 **60.77** 62.99 | - | - | - |
| Fernleaf philodendron (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Fernseher (mqtt) | Reported | 3m, 5m, **13m** | - | - | not armed | - | - | - | clock | 10342 | 69.79 64.9 **45.19** | - | - | - |
| Field maple (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Fishbone Cactus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Flamingo Lily (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Friendship Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Frigate (frigate) | Reported | **48s**, 48s, 11s | - | - | not armed | - | - | - | clock | 342909 | - | - | - | - |
| Gang Bewegung (mqtt) | Reported | **2h**, 2h, 47m | - | - | not armed | - | - | - | clock | 5334 | 152.1 **144.14** 151.2 | - | - | 50% |
| Gang Bewegung Keller Tür (mqtt) | Reported | 4h, 3h, **4h** | - | - | not armed | - | - | - | clock | 1516 | 168 164.12 **162.75** | - | - | 100% |
| Ganglicht ZigBee LED (mqtt) | Reported | 2h, **3h**, 2h | - | - | not armed | - | - | - | clock | 906 | 134.73 140.01 **132.09** | - | - | - |
| Gangsteckdose (mqtt) | Reported | 20m, **21m**, 19m | - | - | not armed | - | - | - | clock | 691 | 152.72 143.58 **114.96** | - | - | - |
| Garage Door Controller (esphome) | Reported | **3m**, 3m, 3m | - | - | not armed | - | - | - | clock | 2324 | - | - | - | - |
| Garagedoor ZigBee (mqtt) | Reported | 4h, **5h**, 4h | - | - | not armed | - | - | - | clock | 195 | **128.81** 151.11 175.12 | - | - | 59.5% |
| Garagentor (tasmota) | Reported | **2m**, 67s, 61s | - | - | not armed | - | - | - | clock | 17506 | **-74.94** -73 -73.02 | - | - | - |
| Gartenhaus Technik (mqtt) | Reported | 30m, 30m, **45m** | - | - | not armed | - | - | - | clock | 1131 | **29.43** 61.93 105.68 | - | - | - |
| Gartenhaus USB Switch Zigbee (mqtt) | Reported | 27m, 34m, **3h** | - | - | not armed | - | - | - | clock | 924 | **84.52** 88.87 87.54 | - | - | - |
| Gefrierschrank (tasmota) | Reported | **64s**, 63s, 63s | - | - | not armed | - | - | - | clock | 23126 | -62.01 **-62.74** -62.48 | - | - | - |
| go-eCharger 252682 (goecharger_mqtt) | Reported | 9s, 8s, **10s** | - | - | not armed | - | - | - | clock | 7206463 | -65.05 **-65.96** -64.96 | - | - | - |
| go-eCharger 270862 (goecharger_mqtt) | Reported | 8s, 8s, **17s** | - | - | not armed | - | - | - | clock | 7471484 | -74.41 -73.88 **-74.53** | - | - | - |
| Golden Pothos (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Grandis (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| GW1100A (ecowitt) | Reported | 63s, 67s, **2m** | - | - | not armed | - | - | - | clock | 88433 | - | - | - | - |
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
| Gästeklo Fenster (mqtt) | Reported | 5h, **6h**, 5h | - | - | not armed | - | - | - | clock | 85 | 156 152.21 **148.42** | - | - | 100% |
| HA Percyta (ha_percyta) | Reported | **47s**, 34s, 34s | - | - | not armed | - | - | - | clock | 8776 | - | - | - | - |
| Heizraum Lüfter Abluft (mqtt) | Reported | 9m, 9m, **14m** | - | - | not armed | - | - | - | clock | 5936 | 107.19 97.26 **88.89** | - | - | - |
| Heizraum Lüfter Zuluft (mqtt) | Reported | 6m, 7m, **7m** | - | - | not armed | - | - | - | clock | 8220 | **50.03** 50.95 52.92 | - | - | - |
| Heizraum Wasser Sensor ZigBee (mqtt) | Reported | **12h**, 8h, 2h | - | - | not armed | - | - | - | clock | 33 | 105.08 98.18 **92.29** | - | - | 100% |
| Heizung (mqtt) | Reported | 12m, **19m**, 10m | - | - | not armed | - | - | - | clock | 12984 | 166.05 162.97 **160.11** | - | - | - |
| Heizungsverteiler EG (mqtt) | Reported | **47s**, 33s, 31s | - | - | not armed | - | - | - | clock | 29447 | 115.95 **106.74** 114.24 | - | - | - |
| Heizungsverteiler OG (mqtt) | Reported | **1h**, 1h, 51m | - | - | not armed | - | - | - | clock | 938 | **88.22** 88.56 88.6 | - | - | - |
| Herd CT Klemme Zigbee (mqtt) | Reported | 69s, **73s**, 65s | - | - | not armed | - | - | - | clock | 30672 | **20.79** 31.09 23.38 | - | - | - |
| Hobbyraum kleines Fenster (mqtt) | Reported | 9h, **12h**, 7h | - | - | not armed | - | - | - | clock | 18 | **120.8** 128 128 | - | - | 100% |
| Hobbyraum Technik (mqtt) | Reported | **45m**, 18m, 22m | - | - | not armed | - | - | - | clock | 2861 | 108.71 **95.5** 112.07 | - | - | - |
| HomeAssistant (beszel_api) | Reported | 63s, **2m**, 74s | - | - | not armed | - | - | - | clock | 42080 | - | - | - | - |
| Hooker’s Pitcher Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Hoya (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Hoya fitchii (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| iCloud3 Integration (icloud3) | Reported | **45m**, 44m, 44m | - | - | not armed | - | - | - | clock | 45421 | - | - | - | - |
| Internet & Server (tasmota) | Reported | 62s, **4m**, 62s | - | - | not armed | - | - | - | clock | 20573 | -60.02 **-61.56** -61 | - | - | - |
| Inverter (solarman) | Reported | 35s, **40s**, 35s | - | - | not armed | - | - | - | clock | 4957000 | - | - | - | 24% |
| Jewel alocasia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Jewel alocasia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Kaffeemaschine Philips (tasmota) | Reported | **66s**, 65s, 61s | - | - | not armed | - | - | - | clock | 23550 | -51.71 -52.79 **-80.37** | - | - | - |
| Kaffeemaschine Solis (tasmota) | Reported | 62s, **62s**, 62s | - | - | not armed | - | - | - | clock | 24968 | -58.77 -57.62 **-60.09** | - | - | - |
| Kallax Plant Light Zigbee (mqtt) | Reported | 28m, 23m, **37m** | - | - | not armed | - | - | - | clock | 1091 | **57.06** 82.32 114.89 | - | - | - |
| Keller Tapo (frigate) | Reported | **39s**, 34s, 30s | - | - | not armed | - | - | - | clock | 75228 | - | - | - | - |
| Kinderbad (tuya) | Reported | 52m, **56m**, 55m | - | - | not armed | - | - | - | clock | 14101 | - | - | - | - |
| Kinderbad Fenster (mqtt) | Reported | **4h**, 3h, 2h | - | - | not armed | - | - | - | clock | 104 | 65.04 47.3 **10.03** | - | - | 100% |
| Kirkii Silver Blue (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Küche (tuya) | Reported | **22m**, 17m, 16m | - | - | not armed | - | - | - | clock | 20454 | - | - | - | - |
| Küche Wasser Sensor ZigBee (mqtt) | Reported | 6h, **6h**, 2h | - | - | not armed | - | - | - | clock | 42 | 65.54 60.57 **60.19** | - | - | 100% |
| Kühlschrank Draußen (tasmota) | Reported | 66s, **2m**, 63s | - | - | not armed | - | - | - | clock | 23027 | **-68.13** -67.88 -67.94 | - | - | - |
| Kühlschrank Drinnen (tasmota) | Reported | 4m, 4m, **5m** | - | - | not armed | - | - | - | clock | 28402 | -77.11 -77.72 **-82.22** | - | - | - |
| L10s Ultra Gen 3 (dreame_vacuum) | Reported | 6m, 5m, **9m** | - | - | not armed | - | - | - | clock | 11271 | - | - | - | - |
| Laceleaf Japanese Maple (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Lacy Rabbit's Foot Fern (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| LED Strip Local (tuya_local) | Reported | 37s, 36s, **45s** | - | - | not armed | - | - | - | clock | 8034 | - | - | - | - |
| LENOVO Lenovo TB-J606F (esphome) | Reported | 2m, **3m**, 2m | - | - | not armed | - | - | - | clock | 13715 | - | - | - | 41% |
| Mesh_24EB (cudy_router) | Reported | 2m, **2m**, 2m | - | - | not armed | - | - | - | clock | 33189 | - | - | - | - |
| Mesh_69F2 (cudy_router) | Reported | 3m, 3m, **3m** | - | - | not armed | - | - | - | clock | 15774 | - | - | - | - |
| MG MG4 ELECTRIC LSJWH4097RN105299 (mqtt) | Reported | 12h, **1 day**, 2m | - | - | not armed | - | - | - | clock | 2470 | - | - | - | 66.8% |
| Mikrowelle (mqtt) | Reported | 7m, **16m**, 7m | - | - | not armed | - | - | - | clock | 14455 | 120.31 127.39 **117.95** | - | - | - |
| Mistletoe Cactus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Money Tree (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Monstera (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Moth orchid (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Mother-in-law’s tongue (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Musa Dwarf Cavendish (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Müllsteckdose (mqtt) | Reported | 3h, 2h, **4h** | - | - | not armed | - | - | - | clock | 1298 | 101.05 74.87 **73.56** | - | - | - |
| Neoregelia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Nous Chair Sensor ZigBee (mqtt) | Reported | 4h, **8h**, 4h | - | - | not armed | - | - | - | clock | 26 | **113.38** 118.72 132 | - | - | 87% |
| O2 Router (mqtt) | Reported | 30s, 30s, **37s** | - | - | not armed | - | - | - | clock | 33821 | **243.97** 244 244 | - | - | - |
| Oncidium Tiny Twinkle 'Fragrance Fantasy' (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Orangina (tuya_local) | Reported | 39s, 36s, **3m** | - | - | not armed | - | - | - | clock | 8156 | - | - | - | - |
| Parlor Palm (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Phalenopsis 'Dora Blue' (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Phalenopsis Biondora (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Phalenopsis Hornglin Vicky 'variegata' (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Phalenopsis Odorion (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Phalenopsis Schilleriana x sib 'Prince' (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Philodendron (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Philodendron (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Philodendron (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Philodendron billietiae (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Philodendron campii (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Philodendron gigas (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Philodendron plowmanii (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Philodendron Subhastatum (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Pink Quill (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Pink Vanda (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Pitcher Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1084 | - | - | - | - |
| Pitcher Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1023 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1084 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1084 | - | - | - | - |
| Plant Tent (mqtt) | Reported | **20m**, 13m, 10m | - | - | not armed | - | - | - | clock | 9215 | 110.06 **98.84** 112.21 | - | - | - |
| Plant Tent Fan (mqtt) | Reported | **2h**, 31m, 47m | - | - | not armed | - | - | - | clock | 943 | 104.03 **91.88** 112.48 | - | - | - |
| Polka Dot Begonia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Polka dot begonia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Polka Dot Begonia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Ponytail Palm (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Pool Pumpe (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pool Temperature ZigBee (mqtt) | Reported | 1h, 1h, **1h** | - | - | not armed | - | - | - | clock | 214 | **84.5** 90.67 91.7 | - | - | 36% |
| Poolregenwasserpumpe (tuya_local) | Reported | 35s, 38s, **56s** | - | - | not armed | - | - | - | clock | 24738 | - | - | - | - |
| Porcelain Flower (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1267 | - | - | - | - |
| Rain Sun Flower (mqtt) | Reported | 3m, 14m, **5h** | - | - | not armed | - | - | - | clock | 10486 | 112.86 **100.1** 119.25 | - | - | 90% |
| RaspberryPi (beszel_api) | Reported | 63s, **2m**, 74s | - | - | not armed | - | - | - | clock | 33664 | - | - | - | - |
| Raven ZZ (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Red Bristle Philodendron (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Regal_Planzen (mqtt) | Reported | 40m, **59m**, 40m | - | - | not armed | - | - | - | clock | 16315 | - | - | - | - |
| Regenwasserpumpe (tasmota) | Reported | 62s, **63s**, 62s | - | - | not armed | - | - | - | clock | 40285 | **-67.47** -63.14 -59.91 | - | - | - |
| Renault Zoe (renault) | Reported | 12m, 8m, **12m** | - | - | not armed | - | - | - | clock | 4773 | - | - | - | 53% |
| Rex Begonia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Rice cactus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| rp2040-paludarium (esphome) | Muted (UNAV) | 14h, **14h**, 2m | - | - | not armed | - | - | - | clock | 4060 | - | - | - | - |
| Rubber Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Rubber Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Rubber Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| S3 Zero - Kallax Licht (esphome) | Reported | **3m**, 3m, 3m | - | - | not armed | - | - | - | clock | 2250 | - | - | - | - |
| s3-zero-lichtschranke (esphome) | Reported | **3m**, 3m, 2m | - | - | not armed | - | - | - | clock | 3353 | - | - | - | - |
| Sago Palm (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Samurai dwarf (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Samurai dwarf (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1023 | - | - | - | - |
| Satin Pothos (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Sauger (tasmota) | Reported | 67s, **2m**, 62s | - | - | not armed | - | - | - | clock | 77601 | -67.99 -71.81 **-71.98** | - | - | - |
| scb (kostal_plenticore) | Reported | 15s, **19s**, 14s | - | - | not armed | - | - | - | clock | 353514 | - | - | - | - |
| Schlafzimmer Fenster (mqtt) | Reported | 4h, **4h**, 4h | - | - | not armed | - | - | - | clock | 76 | 92.06 88.83 **88.18** | - | - | 81% |
| Schlafzimmer Treppenbeleuchtung ZigBee (mqtt) | Reported | 14m, **20m**, 19m | - | - | not armed | - | - | - | clock | 6550 | 93.03 85.26 **44.47** | - | - | - |
| Schreibtisch Links (mqtt) | Reported | 74s, **2m**, 2m | - | - | not armed | - | - | - | clock | 29373 | **50.7** 58.97 54.83 | - | - | - |
| Schreibtisch Links Power Strip (mqtt) | Reported | 44m, 30m, **1h** | - | - | not armed | - | - | - | clock | 900 | **47.93** 61.23 95.78 | - | - | - |
| Schreibtisch Rechts (mqtt) | Reported | 2m, **2m**, 2m | - | - | not armed | - | - | - | clock | 27035 | 40.48 **29.27** 40.01 | - | - | - |
| Schreibtisch Rechts Power Strip (mqtt) | Reported | 34m, 30m, **45m** | - | - | not armed | - | - | - | clock | 1154 | **14.09** 34.35 37.29 | - | - | - |
| Scindapsus (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Sensation peace lily (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Server Plug (mqtt) | Reported | 15m, 13m, **20m** | - | - | not armed | - | - | - | clock | 4207 | 240 240 **240** | - | - | - |
| Shawn (sunseeker) | Reported | **9h**, 9h, 8h | - | - | not armed | - | - | - | clock | 465 | - | - | - | 92% |
| Silver Squill (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Silver Squill (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Smart Meter (mqtt) | Reported | 14s, **14s**, 11s | - | - | not armed | - | - | - | clock | 50530 | - | - | - | - |
| Smart Valve controller (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Snake plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Snake plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Snake plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Snake Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Snake plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Snake plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Solar Forecast Energy AI (solar_forecast_eai) | Reported | **32s**, 31s, 31s | - | - | not armed | - | - | - | clock | 460292 | - | - | - | - |
| Solar Forecast GPM (grid_price_monitor) | Reported | 5m, **5m**, 5m | - | - | not armed | - | - | - | clock | 10987 | - | - | - | - |
| Solar Forecast ML (solar_forecast_ml) | Reported | **32s**, 30s, 31s | - | - | not armed | - | - | - | clock | 127588 | - | - | - | - |
| Solar Forecast STATS (sfml_stats) | Reported | **20s**, 18s, 19s | - | - | not armed | - | - | - | clock | 56446 | - | - | - | - |
| Solar To Home Dynamic Energy Cost (dynamic_energy_cost) | Reported | 1h, **1h**, 1h | - | - | not armed | - | - | - | clock | 47507 | - | - | - | - |
| Soundmaster NR850 (infrared_remotes) | Muted (FRZ) | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Spider Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Spider Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Spülmaschine (ha_washdata) | Reported | 15s, 15s, **30s** | - | - | not armed | - | - | - | clock | 227268 | - | - | - | - |
| Spülmaschine (tasmota) | Reported | 14s, 15s, **3m** | - | - | not armed | - | - | - | clock | 133996 | -61 -61 **-61** | - | - | - |
| Staghorn Fern (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Staghorn Fern (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Staghorn Fern (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Stephans Iphone (icloud3) | Reported | 54m, **58m**, 53m | - | - | not armed | - | - | - | clock | 22193 | - | - | - | - |
| Strimmer (esphome) | Reported | 41m, **43m**, 32m | - | - | not armed | - | - | - | clock | 2173 | - | - | - | - |
| String of Hearts (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| String of Pearls (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Striped Begonia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Striped Begonia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Sun Changing begonia (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Sunlight Intensity (sunlight_intensity) | Reported | 6m, **10m**, 9m | - | - | not armed | - | - | - | clock | 3360 | - | - | - | - |
| T&H Bad ZigBee (mqtt) | Reported | 1h, 1h, **1h** | - | - | not armed | - | - | - | clock | 891 | 91.98 91.36 **89.02** | - | - | 100% |
| T&H Duncan Zigbee (mqtt) | Reported | 1h, **1h**, 1h | - | - | not armed | - | - | - | clock | 456 | 67.18 103.36 **55.51** | - | - | 100% |
| T&H Garage Gefrierschrank ZigBee (mqtt) | Reported | **15m**, 15m, 15m | - | - | not armed | - | - | - | clock | 799 | - | - | - | 100% |
| T&H Garage ZigBee (mqtt) | Reported | 2h, **3h**, 1h | - | - | not armed | - | - | - | clock | 202 | **130.05** 164.16 173.35 | - | - | 38% |
| T&H Gefrierschrank Keller ZigBee (mqtt) | Reported | **55m**, 55m, 55m | - | - | not armed | - | - | - | clock | 400 | 104.54 95.09 **82.13** | - | - | 100% |
| T&H Gästeklo Zigbee (mqtt) | Reported | 1h, **3h**, 2h | - | - | not armed | - | - | - | clock | 371 | 240 240 **240** | - | - | 100% |
| T&H Hobbyraum ZigBee (mqtt) | Reported | 2h, 1h, **5h** | - | - | not armed | - | - | - | clock | 246 | **74.26** 85.19 113.67 | - | - | 100% |
| T&H Kinderbad Zigbee (mqtt) | Reported | **1h**, 1h, 1h | - | - | not armed | - | - | - | clock | 519 | 64.79 **39.93** 69.32 | - | - | 100% |
| T&H Kostal Zigbee (mqtt) | Reported | **30m**, 30m, 30m | - | - | not armed | - | - | - | clock | 459 | 240 240 **240** | - | - | 100% |
| T&H Kühlschrank Draußen ZigBee (mqtt) | Reported | 38m, 35m, **43m** | - | - | not armed | - | - | - | clock | 511 | **63.02** 72 72.17 | - | - | 43% |
| T&H Kühlschrank Drinnen ZigBee (mqtt) | Reported | **47m**, 33m, 45m | - | - | not armed | - | - | - | clock | 459 | **48.07** 49.86 51.94 | - | - | 87% |
| T&H Kühlschrank Keller ZigBee (mqtt) | Reported | 27m, 18m, **28m** | - | - | not armed | - | - | - | clock | 1231 | **75.4** 77.07 85.65 | - | - | 100% |
| T&H Terra LO (mqtt) | Reported | **30m**, 30m, 30m | - | - | not armed | - | - | - | clock | 628 | **88.77** 92.95 125.66 | - | - | 100% |
| T&H Terra LU (mqtt) | Reported | 30m, 30m, **30m** | - | - | not armed | - | - | - | clock | 479 | 88.01 **82.9** 120.08 | - | - | 100% |
| T&H Terra RO (mqtt) | Reported | 30m, 30m, **30m** | - | - | not armed | - | - | - | clock | 541 | 82.92 **77.78** 120.99 | - | - | 100% |
| T&H Terra RU (mqtt) | Reported | 30m, 30m, **30m** | - | - | not armed | - | - | - | clock | 471 | **61.05** 103.69 128 | - | - | 100% |
| T&H Waschküche ZigBee (mqtt) | Reported | 58m, 52m, **1h** | - | - | not armed | - | - | - | clock | 457 | 29.28 16.88 **11.98** | - | - | 100% |
| T&H Weinkeller ZigBee (mqtt) | Reported | **3h**, 2h, 2h | - | - | not armed | - | - | - | clock | 152 | 167.97 164.04 **160.57** | - | - | 56% |
| Tavascan (tibber) | Reported | **3m**, 2m, 3m | - | - | not armed | - | - | - | clock | 21020 | - | - | - | 54% |
| Terrarium Controller (mqtt) | Reported | 28m, 30m, **40m** | - | - | not armed | - | - | - | clock | 1695 | 41.6 39.15 **34.91** | - | - | - |
| Terrasse Tapo (frigate) | Reported | 39s, **2h**, 16s | - | - | not armed | - | - | - | clock | 75327 | - | - | - | - |
| Tibber Pulse+Bridge (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Tibber Pulse+Bridge \[local push\] (tibber_local) | Muted (BAT) | 41s, **43s**, 42s | - | - | not armed | - | - | - | clock | 1497528 | - | - | - | **0%** |
| Treppe LED Lichterkette Zigbee (mqtt) | Reported | 15m, **18m**, 8m | - | - | not armed | - | - | - | clock | 5563 | 192.17 195.99 **192.01** | - | - | - |
| Treppenhaus (mqtt) | Reported | 55m, 55m, **2h** | - | - | not armed | - | - | - | clock | 4157 | 91.7 **88.11** 88.2 | - | - | 100% |
| Trockner & Waschmaschine Button (mqtt) | Reported | 8h, **8h**, 4h | - | - | not armed | - | - | - | clock | 37 | 167.99 **164** 164.05 | - | - | 100% |
| Trockner (ha_washdata) | Reported | 22s, **23s**, 18s | - | - | not armed | - | - | - | clock | 131887 | - | - | - | - |
| Trockner (tasmota) | Reported | 21s, **38s**, 18s | - | - | not armed | - | - | - | clock | 85095 | -57.45 **-57.98** -57.84 | - | - | - |
| Ugreen Nas (beszel_api) | Reported | 63s, **2m**, 74s | - | - | not armed | - | - | - | clock | 79952 | - | - | - | - |
| Umbrella Tree (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Ups0 (nut) | Reported | 9m, 12m, **12m** | - | - | not armed | - | - | - | clock | 19999 | - | - | - | 100% |
| US2000 (nut) | Reported | 48m, 48m, **56m** | - | - | not armed | - | - | - | clock | 1060 | - | - | - | 100% |
| Vanilla Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Vanilla Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Variegated Giant Pothos (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Variegated ivy (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Variegated lance leaf pothos (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Variegated Peace Lily (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Velux WLR 160 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Velvet Cardboard Anthurium (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Velvet Leaf Philodendron (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Waschküche Fenster (mqtt) | Reported | **6h**, 4h, 4h | - | - | not armed | - | - | - | clock | 43 | 168.02 164.04 **160.1** | - | - | 100% |
| Waschmaschine (ha_washdata) | Reported | 20s, **23s**, 19s | - | - | not armed | - | - | - | clock | 157086 | - | - | - | - |
| Waschmaschine (tasmota) | Reported | 19s, **23s**, 21s | - | - | not armed | - | - | - | clock | 88473 | -58.94 -59 **-59** | - | - | - |
| Watermeter (homewizard) | Reported | 43s, 41s, **44s** | - | - | not armed | - | - | - | clock | 100880 | - | - | - | - |
| Weeping Fig (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1145 | - | - | - | - |
| Weihnachtsbaum ZigBee (mqtt) | Reported | 14m, **17m**, 11m | - | - | not armed | - | - | - | clock | 13043 | 86.78 92.71 **66.28** | - | - | - |
| Whale fin snake plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| White IR Sender (mqtt) | Reported | 11h, **16h**, 8h | - | - | not armed | - | - | - | clock | 38 | **52.01** 72 132 | - | - | 100% |
| Wintergarten Plant Light (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Wintergarten Tür (mqtt) | Reported | **4h**, 4h, 2h | - | - | not armed | - | - | - | clock | 205 | 69.49 60.11 **53.76** | - | - | 100% |
| Wohnzimmer (tuya) | Reported | **21m**, 18m, 18m | - | - | not armed | - | - | - | clock | 21233 | - | - | - | - |
| Wohnzimmer Pflanzenlampe (mqtt) | Reported | 20m, **33m**, 16m | - | - | not armed | - | - | - | clock | 2611 | 60.63 **56.61** 64.12 | - | - | - |
| ZbDongel M21 Router Garage (mqtt) | Reported | **8h**, 6h, 4h | - | - | not armed | - | - | - | clock | 132 | **131.32** 156.21 171.14 | - | - | - |
| ZbDongel M21 Router Gartenhaus (mqtt) | Reported | 1h, 1h, **3h** | - | - | not armed | - | - | - | clock | 244 | **84.55** 88.78 93.96 | - | - | - |
| Zirkulationspumpe ZigBee (mqtt) | Reported | 12m, **14m**, 9m | - | - | not armed | - | - | - | clock | 4953 | 66.44 70.26 **48.55** | - | - | - |
| Zz Plant (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |
| Zz Zenzi (planta) | Reported | 6m, 9m, **9m** | - | - | not armed | - | - | - | clock | 1206 | - | - | - | - |

347 watched devices.
