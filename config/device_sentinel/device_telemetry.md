# Device Sentinel v0.31.12 Learned Statistics

Written 21 December 2026 at 08:00 (daily brief)

How to read this file: [The Diagnostic Reports](https://github.com/TheThinkingHome/device_sentinel/wiki/The-Diagnostic-Reports) on the Device Sentinel wiki.

All series read newest first. SIGNAL is each device's daily low, its time-weighted 5th percentile, over the last 30 days. A bad day, one whose low fell below that day's bad-day line, is ~~struck~~; the lowest day is **bold**; a rail-only day shows as a dash. ITS NORMAL and BAD-DAY LINE are today's, the figures the dashboard shows on the device's page: a link is weak on a day its low falls below the bad-day line. A warning sign at the front of the cell marks a device that spoke for three days and said nothing but the rail fill value: a stuck reading that shows as perfect signal and is the opposite, a near-certain fault worth a power cycle or a re-bind. BAT LEVEL is the daily battery level, with any reading at or below the low threshold **bold**. excl means signal-muted: still recorded, not judged.

STATUS is Reported (judged for everything) or Muted with the reason in parentheses: GLB global (all judgment off), BAT battery, SIG signal, FRZ freeze, UNAV unavailable. GLB shows alone; the section reasons combine, Muted (BAT, FRZ). A muted device keeps recording; muting suppresses judgment, not observation.

Rule: a device's freeze window is the shorter of two rhythms, plus the grace margin. TRIMMED is the **Trimmed Maximum**: of the last 14 days' longest gaps, the top 1 are ~~set aside~~ and the longest of the rest is the rhythm. k=1 once a device has 7 daily maxima; below that nothing is trimmed and the window basis is the plain maximum (too few samples to tell an outlier from the rhythm).

LOG-NORMAL is the **Log-Normal Percentile**: from a device's 28th day, over up to its last 42, it works on the logarithm of each day's longest gap, sets aside every day more than 2.5 spreads above or below the mean, again until none is, and takes the mean of the rest plus 1.2816 spreads, the 90th-percentile day; the spread never reads below 0.15. A firmware update, a battery change or a re-pair starts its days again. RULE IN USE names the shorter, with the days it read; WINDOW is the wait judgment uses. DAYS READ / SET ASIDE and TYPICAL / SPREAD are the Log-Normal Percentile's working: TYPICAL is the device's usual longest gap and SPREAD how far its days scatter around it, as a share.

From Dec 20 15:07: 0 device(s) waited on the Trimmed Maximum and 0 on the Log-Normal Percentile at the fold; 0 frozen listing(s) were made under the Log-Normal Percentile, 0 of them by a device that spoke again before the Trimmed Maximum would have listed it.

Tunables: grace 300 s, storm 15 devices/2 s (exempt at 10/h), taint debounce 10 min + 10% of window, arming floor 7 days, judge on 14 days, keep 180 days.

## Devices With a Fault (26)

As of 21 December 2026 at 08:00. Every device with a fault, grouped by family. A duration is how long the fault had lasted when this was written. The tag is the problem list state: open, acknowledged (silenced from notifications, still shown here), or removed from the list by hand while the fault persists.

### Freeze

- **Ankleidezimmer Pflanzenlampe** (unavailable) for 12h [○ open]
- **esp32 c3 mini - goe22-controll** (never_reported) for 6h [○ open]
- **Everything Presence Lite f1c0d0** (unavailable) for 8h [○ open]
- **GX53 B1** (never_reported) for 6h [○ open]
- **GX53 B2** (never_reported) for 6h [○ open]
- **GX53 C1** (never_reported) for 6h [○ open]
- **GX53 C2** (never_reported) for 6h [○ open]
- **GX53 G1** (never_reported) for 6h [○ open]
- **GX53 G2** (never_reported) for 6h [○ open]
- **GX53 G3** (never_reported) for 6h [○ open]
- **GX53 G4** (never_reported) for 6h [○ open]
- **GX53 G5** (never_reported) for 6h [○ open]
- **GX53 S1** (never_reported) for 6h [○ open]
- **GX53 S2** (never_reported) for 6h [○ open]
- **GX53 SM1** (never_reported) for 6h [○ open]
- **GX53 SM2** (never_reported) for 6h [○ open]
- **GX53 SO1** (never_reported) for 6h [○ open]
- **GX53 SO2** (never_reported) for 6h [○ open]
- **GX53 SO3** (never_reported) for 6h [○ open]
- **GX53 SO4** (never_reported) for 6h [○ open]
- **Pool Pumpe** (never_reported) for 6h [○ open]
- **Smart Valve controller** (never_reported) for 6h [○ open]
- **Soundmaster NR850** (never_reported) for 6h [○ open]
- **Tibber Pulse+Bridge** (never_reported) for 6h [○ open]
- **Velux WLR 160** (never_reported) for 6h [○ open]
- **Wintergarten Plant Light** (never_reported) for 6h [○ open]

## Learned Statistics

| DEVICE (INTEGRATION) | STATUS | GAPS (K=1) | TRIMMED | LOG-NORMAL | RULE IN USE | WINDOW | DAYS READ / SET ASIDE | TYPICAL / SPREAD | CLOCK | EVENTS | SIGNAL | ITS NORMAL | BAD-DAY LINE | BAT LEVEL (floors alkaline 10% / lithium 20% / rechargeable 20%) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| AC Din Rail Switch (tuya_local) | Reported | 41s, **47s** | - | - | not armed | - | - | - | clock | 12512 | - | - | - | - |
| Aeotec Repeater 2 (mqtt) | Reported | 1h, **4h** | - | - | not armed | - | - | - | clock | 341 | **102.76** 120.22 | - | - | - |
| Alii Fig (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Alocasia boyceana (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Alocasia Dragons Breath (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Alocasia scalprum (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Aloe Vera (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Aloe Vera (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Amazonian Zebra Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Angel wings (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Angel wings (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Ankleidezimmer Pflanzenlampe (mqtt) | Reported | 8m, **17m** | - | - | not armed | - | - | - | clock | 4014 | **92.98** 107.01 | - | - | - |
| Aqara Vibration & Gilt Sensor (mqtt) | Reported | 2h, **2h** | - | - | not armed | - | - | - | clock | 397 | **20.99** 40.53 | - | - | 50% |
| Arrowhead plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 656 | - | - | - | - |
| Arrowhead plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Autos Tapo (frigate) | Reported | **34s**, 11s | - | - | not armed | - | - | - | clock | 58488 | - | - | - | - |
| Backofen (tasmota) | Reported | 33s, **7m** | - | - | not armed | - | - | - | clock | 70279 | **-52.77** -48.97 | - | - | - |
| Bad (tuya) | Reported | 49m, **53m** | - | - | not armed | - | - | - | clock | 11058 | - | - | - | - |
| Bad Fenster (mqtt) | Reported | **12h**, 5h | - | - | not armed | - | - | - | clock | 42 | 62.97 **36.2** | - | - | 100% |
| Bad Nachtlicht (mqtt) | Reported | **40m**, 30m | - | - | not armed | - | - | - | clock | 1896 | **45.38** 80.23 | - | - | - |
| Bad Spiegellicht (mqtt) | Reported | **11m**, 10m | - | - | not armed | - | - | - | clock | 3741 | **46.03** 47.42 | - | - | - |
| Battery 1 (esphome) | Reported | **67s**, 50s | - | - | not armed | - | - | - | clock | 122039 | - | - | - | 78% |
| Battery 2 (esphome) | Reported | **53s**, 44s | - | - | not armed | - | - | - | clock | 119356 | - | - | - | 73% |
| Battery Charge From Solar Dynamic Energy Cost (dynamic_energy_cost) | Reported | **1h**, 1h | - | - | not armed | - | - | - | clock | 6838 | - | - | - | - |
| Batwing Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Beetle Peperomia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Begonia Sinbad (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Bett Plug Left (mqtt) | Reported | **2m**, 86s | - | - | not armed | - | - | - | clock | 21514 | **98.96** 117.88 | - | - | - |
| Bett Plug Right (mqtt) | Reported | 89s, **2m** | - | - | not armed | - | - | - | clock | 20987 | **98.1** 116.94 | - | - | - |
| Bett Strip (mqtt) | Reported | 10m, **18m** | - | - | not armed | - | - | - | clock | 6096 | **86.76** 119.53 | - | - | - |
| Birdseye (frigate) | Reported | 5m, **9m** | - | - | not armed | - | - | - | clock | 650 | - | - | - | - |
| BKw (tasmota) | Reported | 53s, **71s** | - | - | not armed | - | - | - | clock | 44652 | **-62.98** -61.2 | - | - | - |
| Blue Oil Fern (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Blue Star Fern (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Blue Vanda (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Boiler (mqtt) | Reported | **56m**, 44m | - | - | not armed | - | - | - | clock | 1247 | 99.54 **89.04** | - | - | 91% |
| BookStack: Homeassistant Sync (bookstack_sync) | Reported | **2m** | - | - | not armed | - | - | - | clock | 469 | - | - | - | - |
| Brassidium orchid (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Button ZigBee (mqtt) | Reported | 1h, **4h** | - | - | not armed | - | - | - | clock | 62 | **57.78** 86.7 | - | - | 100% |
| Canna lily (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Chinese Evergreen (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Chinese Hibiscus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Chinese Money Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Claret Hoya (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Coleus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Coleus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Coleus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Coleus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Corn Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Croton (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Cryptanthus Bivittatus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Cryptanthus Zonatus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| CUPRA Tavascan (ELECTRIC_VEHICLES) (octopus_germany) | Reported | 5m, **5m** | - | - | not armed | - | - | - | clock | 2360 | - | - | - | 67% |
| Cupra Tavascan (vag_connect) | Reported | 9h, **16h** | - | - | not armed | - | - | - | seen | 1739 | - | - | - | 67% |
| D9 Max Gen 2 (dreame_vacuum) | Reported | **5m**, 5m | - | - | not armed | - | - | - | clock | 3864 | - | - | - | - |
| Dachfenster Wintergarten Links (mqtt) | Reported | 4h, **7h** | - | - | not armed | - | - | - | clock | 36 | 117.1 **112.28** | - | - | 100% |
| Dachfenster Wintergarten Rechts (mqtt) | Reported | 4h, **6h** | - | - | not armed | - | - | - | clock | 40 | 60.99 **44.68** | - | - | 100% |
| Dendrobium (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Dendrobium Berry Oda (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Desk Paludarium Links (mqtt) | Reported | 25m, **2h** | - | - | not armed | - | - | - | clock | 1012 | 67.38 **48.52** | - | - | - |
| Desk Paludarium Turm Links (mqtt) | Muted (UNAV) | 15m, **17m** | - | - | not armed | - | - | - | clock | 522 | 57.17 **44.56** | - | - | - |
| Desk Paludarium Turm Rechts (mqtt) | Muted (UNAV) | **15m**, 11m | - | - | not armed | - | - | - | clock | 808 | 77.46 **76.92** | - | - | - |
| Dieffenbachia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Dieffenbachia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Dieffenbachia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Ding Dong Tapo (frigate) | Reported | **2h**, 30s | - | - | not armed | - | - | - | clock | 57810 | - | - | - | - |
| Doritaenopsis orchid (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Dove Orchid (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Dracaena pinguicula (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Duncan (tuya) | Reported | **5h**, 3h | - | - | not armed | - | - | - | clock | 1950 | - | - | - | - |
| Duncan Fenster (mqtt) | Reported | **11h**, 8h | - | - | not armed | - | - | - | clock | 29 | **108** 124 | - | - | 98% |
| Duncan Lichtschalter (mqtt) | Reported | 7m, **11m** | - | - | not armed | - | - | - | clock | 6500 | **97.28** 119.08 | - | - | - |
| Dunstabzugshaube (mqtt) | Reported | **3m**, 2m | - | - | not armed | - | - | - | clock | 25204 | 62.55 **60.36** | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Elephant ear (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Elephant ear (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Elephant ear (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Emerald Gem Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| EMQX Broker (mqtt) | Reported | **40s**, 37s | - | - | not armed | - | - | - | clock | 19511 | - | - | - | - |
| Enya Schreibtisch (mqtt) | Reported | 8m, **17m** | - | - | not armed | - | - | - | clock | 5257 | **100.3** 119.92 | - | - | - |
| Enyas Iphone (icloud3) | Reported | 59m, **59m** | - | - | not armed | - | - | - | clock | 45906 | - | - | - | - |
| esp32 c3 mini - bett nachtlicht (esphome) | Reported | **3m**, 2m | - | - | not armed | - | - | - | clock | 6108 | - | - | - | - |
| esp32 c3 mini - goe22-controll (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| esp32 c3 mini - large Paludarium (esphome) | Muted (UNAV) | **14h**, 30m | - | - | not armed | - | - | - | clock | 12218 | - | - | - | - |
| esp32 c3 mini - picture light (esphome) | Reported | 3m, **3m** | - | - | not armed | - | - | - | clock | 1668 | - | - | - | - |
| esp32 c3 mini - Treppenhaus (esphome) | Reported | 2m, **3m** | - | - | not armed | - | - | - | clock | 1760 | - | - | - | - |
| esp32 c3 zero - epever (esphome) | Reported | **82s**, 60s | - | - | not armed | - | - | - | clock | 14668 | - | - | - | - |
| esp32 c6 zero - paludarium (esphome) | Reported | 3m, **3m** | - | - | not armed | - | - | - | clock | 2109 | - | - | - | - |
| esp32 s3 zero - deye8k (esphome) | Reported | 2m, **3m** | - | - | not armed | - | - | - | clock | 6229 | -70.74 **-70.98** | - | - | - |
| Esszimmer Licht (mqtt) | Reported | 1h, **1h** | - | - | not armed | - | - | - | clock | 505 | **47.63** 52.11 | - | - | - |
| Esszimmer Tür (mqtt) | Reported | **2h**, 2h | - | - | not armed | - | - | - | clock | 295 | **56.19** 69.95 | - | - | 100% |
| Everything Presence Lite f1c0d0 (esphome) | Reported | **4h**, 2h | - | - | not armed | - | - | - | clock | 5489 | - | - | - | - |
| EZ1-M (apsystems) | Reported | **24s**, 23s | - | - | not armed | - | - | - | clock | 228885 | - | - | - | - |
| False Christmas cactus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| False Shamrock (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Felicity LiFePO4 (esphome) | Reported | **2m**, 2m | - | - | not armed | - | - | - | clock | 40090 | - | - | - | 75.5% |
| Fenster Licht Hinten ZigBee (mqtt) | Reported | 9m, **17m** | - | - | not armed | - | - | - | clock | 5247 | **96.96** 115.58 | - | - | - |
| Fenster Licht Keller (mqtt) | Reported | 21m, **26m** | - | - | not armed | - | - | - | clock | 1773 | **72.92** 84.6 | - | - | - |
| Fenster Licht Vorne ZigBee (mqtt) | Reported | **2m**, 2m | - | - | not armed | - | - | - | clock | 20746 | **60.77** 62.99 | - | - | - |
| Fernleaf philodendron (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Fernseher (mqtt) | Reported | 5m, **13m** | - | - | not armed | - | - | - | clock | 7751 | 64.9 **45.19** | - | - | - |
| Field maple (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Fishbone Cactus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Flamingo Lily (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Friendship Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Frigate (frigate) | Reported | **48s**, 11s | - | - | not armed | - | - | - | clock | 262472 | - | - | - | - |
| Gang Bewegung (mqtt) | Reported | **2h**, 47m | - | - | not armed | - | - | - | clock | 3917 | **144.14** 151.2 | - | - | 50% |
| Gang Bewegung Keller Tür (mqtt) | Reported | 3h, **4h** | - | - | not armed | - | - | - | clock | 1121 | 164.12 **162.75** | - | - | 100% |
| Ganglicht ZigBee LED (mqtt) | Reported | **3h**, 2h | - | - | not armed | - | - | - | clock | 774 | 140.01 **132.09** | - | - | - |
| Gangsteckdose (mqtt) | Reported | **21m**, 19m | - | - | not armed | - | - | - | clock | 577 | 143.58 **114.96** | - | - | - |
| Garage Door Controller (esphome) | Reported | 3m, **3m** | - | - | not armed | - | - | - | clock | 1834 | - | - | - | - |
| Garagedoor ZigBee (mqtt) | Reported | **5h**, 4h | - | - | not armed | - | - | - | clock | 138 | **151.11** 175.12 | - | - | 59.5% |
| Garagentor (tasmota) | Reported | **67s**, 61s | - | - | not armed | - | - | - | clock | 13545 | -73 **-73.02** | - | - | - |
| Gartenhaus Technik (mqtt) | Reported | 30m, **45m** | - | - | not armed | - | - | - | clock | 826 | **61.93** 105.68 | - | - | - |
| Gartenhaus USB Switch Zigbee (mqtt) | Reported | 34m, **3h** | - | - | not armed | - | - | - | clock | 672 | 88.87 **87.54** | - | - | - |
| Gefrierschrank (tasmota) | Reported | 63s, **63s** | - | - | not armed | - | - | - | clock | 17876 | **-62.74** -62.48 | - | - | - |
| go-eCharger 252682 (goecharger_mqtt) | Reported | 8s, **10s** | - | - | not armed | - | - | - | clock | 5567191 | **-65.96** -64.96 | - | - | - |
| go-eCharger 270862 (goecharger_mqtt) | Reported | 8s, **17s** | - | - | not armed | - | - | - | clock | 5768676 | -73.88 **-74.53** | - | - | - |
| Golden Pothos (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Grandis (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| GW1100A (ecowitt) | Reported | 67s, **2m** | - | - | not armed | - | - | - | clock | 68293 | - | - | - | - |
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
| Gästeklo Fenster (mqtt) | Reported | **6h**, 5h | - | - | not armed | - | - | - | clock | 68 | 152.21 **148.42** | - | - | 100% |
| HA Percyta (ha_percyta) | Reported | **34s**, 34s | - | - | not armed | - | - | - | clock | 6843 | - | - | - | - |
| Heizraum Lüfter Abluft (mqtt) | Reported | 9m, **14m** | - | - | not armed | - | - | - | clock | 4349 | 97.26 **88.89** | - | - | - |
| Heizraum Lüfter Zuluft (mqtt) | Reported | 7m, **7m** | - | - | not armed | - | - | - | clock | 6281 | **50.95** 52.92 | - | - | - |
| Heizraum Wasser Sensor ZigBee (mqtt) | Reported | **8h**, 2h | - | - | not armed | - | - | - | clock | 25 | 98.18 **92.29** | - | - | 100% |
| Heizung (mqtt) | Reported | **19m**, 10m | - | - | not armed | - | - | - | clock | 10240 | 162.97 **160.11** | - | - | - |
| Heizungsverteiler EG (mqtt) | Reported | **33s**, 31s | - | - | not armed | - | - | - | clock | 22544 | **106.74** 114.24 | - | - | - |
| Heizungsverteiler OG (mqtt) | Reported | **1h**, 51m | - | - | not armed | - | - | - | clock | 772 | **88.56** 88.6 | - | - | - |
| Herd CT Klemme Zigbee (mqtt) | Reported | **73s**, 65s | - | - | not armed | - | - | - | clock | 23569 | 31.09 **23.38** | - | - | - |
| Hobbyraum kleines Fenster (mqtt) | Reported | **12h**, 7h | - | - | not armed | - | - | - | clock | 14 | 128 **128** | - | - | 100% |
| Hobbyraum Technik (mqtt) | Reported | 18m, **22m** | - | - | not armed | - | - | - | clock | 2141 | **95.5** 112.07 | - | - | - |
| HomeAssistant (beszel_api) | Reported | **2m**, 74s | - | - | not armed | - | - | - | clock | 32500 | - | - | - | - |
| Hooker’s Pitcher Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Hoya (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Hoya fitchii (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| iCloud3 Integration (icloud3) | Reported | 44m, **44m** | - | - | not armed | - | - | - | clock | 44531 | - | - | - | - |
| Internet & Server (tasmota) | Reported | **4m**, 62s | - | - | not armed | - | - | - | clock | 15920 | **-61.56** -61 | - | - | - |
| Inverter (solarman) | Reported | **40s**, 35s | - | - | not armed | - | - | - | clock | 3814316 | - | - | - | 89% |
| Jewel alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Jewel alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Kaffeemaschine Philips (tasmota) | Reported | **65s**, 61s | - | - | not armed | - | - | - | clock | 18366 | -52.79 **-80.37** | - | - | - |
| Kaffeemaschine Solis (tasmota) | Reported | **62s**, 62s | - | - | not armed | - | - | - | clock | 19541 | -57.62 **-60.09** | - | - | - |
| Kallax Plant Light Zigbee (mqtt) | Reported | 23m, **37m** | - | - | not armed | - | - | - | clock | 838 | **82.32** 114.89 | - | - | - |
| Keller Tapo (frigate) | Reported | **34s**, 30s | - | - | not armed | - | - | - | clock | 57472 | - | - | - | - |
| Kinderbad (tuya) | Reported | **56m**, 55m | - | - | not armed | - | - | - | clock | 10585 | - | - | - | - |
| Kinderbad Fenster (mqtt) | Reported | **3h**, 2h | - | - | not armed | - | - | - | clock | 78 | 47.3 **10.03** | - | - | 100% |
| Kirkii Silver Blue (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Küche (tuya) | Reported | **17m**, 16m | - | - | not armed | - | - | - | clock | 16085 | - | - | - | - |
| Küche Wasser Sensor ZigBee (mqtt) | Reported | **6h**, 2h | - | - | not armed | - | - | - | clock | 33 | 60.57 **60.19** | - | - | 100% |
| Kühlschrank Draußen (tasmota) | Reported | **2m**, 63s | - | - | not armed | - | - | - | clock | 17775 | -67.88 **-67.94** | - | - | - |
| Kühlschrank Drinnen (tasmota) | Reported | 4m, **5m** | - | - | not armed | - | - | - | clock | 21968 | -77.72 **-82.22** | - | - | - |
| L10s Ultra Gen 3 (dreame_vacuum) | Reported | 5m, **9m** | - | - | not armed | - | - | - | clock | 11051 | - | - | - | - |
| Laceleaf Japanese Maple (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Lacy Rabbit's Foot Fern (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| LED Strip Local (tuya_local) | Reported | 36s, **45s** | - | - | not armed | - | - | - | clock | 6205 | - | - | - | - |
| LENOVO Lenovo TB-J606F (esphome) | Reported | **3m**, 2m | - | - | not armed | - | - | - | clock | 10339 | - | - | - | 41% |
| Mesh_24EB (cudy_router) | Reported | **2m**, 2m | - | - | not armed | - | - | - | clock | 24715 | - | - | - | - |
| Mesh_69F2 (cudy_router) | Reported | 3m, **3m** | - | - | not armed | - | - | - | clock | 12158 | - | - | - | - |
| MG MG4 ELECTRIC LSJWH4097RN105299 (mqtt) | Reported | **1 day**, 2m | - | - | not armed | - | - | - | clock | 599 | - | - | - | 90% |
| Mikrowelle (mqtt) | Reported | **16m**, 7m | - | - | not armed | - | - | - | clock | 10830 | 127.39 **117.95** | - | - | - |
| Mistletoe Cactus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Money Tree (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Monstera (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Moth orchid (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Mother-in-law’s tongue (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Musa Dwarf Cavendish (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Müllsteckdose (mqtt) | Reported | 2h, **4h** | - | - | not armed | - | - | - | clock | 1012 | 74.87 **73.56** | - | - | - |
| Neoregelia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Nous Chair Sensor ZigBee (mqtt) | Reported | **8h**, 4h | - | - | not armed | - | - | - | clock | 19 | **118.72** 132 | - | - | 87% |
| O2 Router (mqtt) | Reported | 30s, **37s** | - | - | not armed | - | - | - | clock | 25088 | 244 **244** | - | - | - |
| Oncidium Tiny Twinkle 'Fragrance Fantasy' (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Orangina (tuya_local) | Reported | 36s, **3m** | - | - | not armed | - | - | - | clock | 6286 | - | - | - | - |
| Parlor Palm (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Phalenopsis 'Dora Blue' (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Phalenopsis Biondora (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Phalenopsis Hornglin Vicky 'variegata' (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Phalenopsis Odorion (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Phalenopsis Schilleriana x sib 'Prince' (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Philodendron (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Philodendron (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Philodendron (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Philodendron billietiae (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Philodendron campii (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Philodendron gigas (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Philodendron plowmanii (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Philodendron Subhastatum (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Pink Quill (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Pink Vanda (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Pitcher Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 656 | - | - | - | - |
| Pitcher Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 654 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 656 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 656 | - | - | - | - |
| Plant Tent (mqtt) | Reported | **13m**, 10m | - | - | not armed | - | - | - | clock | 6902 | **98.84** 112.21 | - | - | - |
| Plant Tent Fan (mqtt) | Reported | 31m, **47m** | - | - | not armed | - | - | - | clock | 717 | **91.88** 112.48 | - | - | - |
| Polka Dot Begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Polka dot begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Polka Dot Begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Ponytail Palm (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Pool Pumpe (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pool Temperature ZigBee (mqtt) | Reported | 1h, **1h** | - | - | not armed | - | - | - | clock | 165 | **90.67** 91.7 | - | - | 36% |
| Poolregenwasserpumpe (tuya_local) | Reported | 38s, **56s** | - | - | not armed | - | - | - | clock | 19122 | - | - | - | - |
| Porcelain Flower (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 662 | - | - | - | - |
| Rain Sun Flower (mqtt) | Reported | 14m, **5h** | - | - | not armed | - | - | - | clock | 7612 | **100.1** 119.25 | - | - | 90% |
| RaspberryPi (beszel_api) | Reported | **2m**, 74s | - | - | not armed | - | - | - | clock | 26000 | - | - | - | - |
| Raven ZZ (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Red Bristle Philodendron (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Regal_Planzen (mqtt) | Reported | **59m**, 40m | - | - | not armed | - | - | - | clock | 11457 | - | - | - | - |
| Regenwasserpumpe (tasmota) | Reported | **63s**, 62s | - | - | not armed | - | - | - | clock | 25999 | **-63.14** -59.91 | - | - | - |
| Renault Zoe (renault) | Reported | 8m, **12m** | - | - | not armed | - | - | - | clock | 3681 | - | - | - | 66% |
| Rex Begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Rice cactus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| rp2040-paludarium (esphome) | Muted (UNAV) | **14h**, 2m | - | - | not armed | - | - | - | clock | 2978 | - | - | - | - |
| Rubber Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Rubber Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Rubber Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| S3 Zero - Kallax Licht (esphome) | Reported | 3m, **3m** | - | - | not armed | - | - | - | clock | 1701 | - | - | - | - |
| s3-zero-lichtschranke (esphome) | Reported | **3m**, 2m | - | - | not armed | - | - | - | clock | 2336 | - | - | - | - |
| Sago Palm (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Samurai dwarf (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Samurai dwarf (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 654 | - | - | - | - |
| Satin Pothos (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Sauger (tasmota) | Reported | **2m**, 62s | - | - | not armed | - | - | - | clock | 40995 | -71.81 **-71.98** | - | - | - |
| scb (kostal_plenticore) | Reported | **19s**, 14s | - | - | not armed | - | - | - | clock | 273042 | - | - | - | - |
| Schlafzimmer Fenster (mqtt) | Reported | **4h**, 4h | - | - | not armed | - | - | - | clock | 57 | 88.83 **88.18** | - | - | 81% |
| Schlafzimmer Treppenbeleuchtung ZigBee (mqtt) | Reported | **20m**, 19m | - | - | not armed | - | - | - | clock | 4741 | 85.26 **44.47** | - | - | - |
| Schreibtisch Links (mqtt) | Reported | **2m**, 2m | - | - | not armed | - | - | - | clock | 22283 | 58.97 **54.83** | - | - | - |
| Schreibtisch Links Power Strip (mqtt) | Reported | 30m, **1h** | - | - | not armed | - | - | - | clock | 653 | **61.23** 95.78 | - | - | - |
| Schreibtisch Rechts (mqtt) | Reported | **2m**, 2m | - | - | not armed | - | - | - | clock | 20751 | **29.27** 40.01 | - | - | - |
| Schreibtisch Rechts Power Strip (mqtt) | Reported | 30m, **45m** | - | - | not armed | - | - | - | clock | 861 | **34.35** 37.29 | - | - | - |
| Scindapsus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Sensation peace lily (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Server Plug (mqtt) | Reported | 13m, **20m** | - | - | not armed | - | - | - | clock | 3032 | 240 **240** | - | - | - |
| Shawn (sunseeker) | Reported | **9h**, 8h | - | - | not armed | - | - | - | clock | 240 | - | - | - | 92% |
| Silver Squill (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Silver Squill (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Smart Meter (mqtt) | Reported | **14s**, 11s | - | - | not armed | - | - | - | clock | 39025 | - | - | - | - |
| Smart Tank 7000 series (hp_printer) | Muted (UNAV) | **13h**, 70s | - | - | not armed | - | - | - | clock | 19639 | - | - | - | - |
| Smart Valve controller (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Snake plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Snake plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Snake plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Snake Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Snake plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Snake plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Solar Forecast Energy AI (solar_forecast_eai) | Reported | **31s**, 31s | - | - | not armed | - | - | - | clock | 354492 | - | - | - | - |
| Solar Forecast GPM (grid_price_monitor) | Reported | **5m**, 5m | - | - | not armed | - | - | - | clock | 8491 | - | - | - | - |
| Solar Forecast ML (solar_forecast_ml) | Reported | 30s, **31s** | - | - | not armed | - | - | - | clock | 93023 | - | - | - | - |
| Solar Forecast STATS (sfml_stats) | Reported | 18s, **19s** | - | - | not armed | - | - | - | clock | 43600 | - | - | - | - |
| Solar To Home Dynamic Energy Cost (dynamic_energy_cost) | Reported | **1h**, 1h | - | - | not armed | - | - | - | clock | 30818 | - | - | - | - |
| Soundmaster NR850 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Spider Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Spider Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Spülmaschine (ha_washdata) | Reported | 15s, **30s** | - | - | not armed | - | - | - | clock | 162557 | - | - | - | - |
| Spülmaschine (tasmota) | Reported | 15s, **3m** | - | - | not armed | - | - | - | clock | 97507 | -61 **-61** | - | - | - |
| Staghorn Fern (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Staghorn Fern (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Staghorn Fern (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Stephans Iphone (icloud3) | Reported | **58m**, 53m | - | - | not armed | - | - | - | clock | 17929 | - | - | - | - |
| Strimmer (esphome) | Reported | **43m**, 32m | - | - | not armed | - | - | - | clock | 1430 | - | - | - | - |
| String of Hearts (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| String of Pearls (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Striped Begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Striped Begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Sun Changing begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Sunlight Intensity (sunlight_intensity) | Reported | **10m**, 9m | - | - | not armed | - | - | - | clock | 2596 | - | - | - | - |
| T&H Bad ZigBee (mqtt) | Reported | 1h, **1h** | - | - | not armed | - | - | - | clock | 627 | 91.36 **89.02** | - | - | 100% |
| T&H Duncan Zigbee (mqtt) | Reported | **1h**, 1h | - | - | not armed | - | - | - | clock | 346 | 103.36 **55.51** | - | - | 100% |
| T&H Garage Gefrierschrank ZigBee (mqtt) | Reported | **15m**, 15m | - | - | not armed | - | - | - | clock | 609 | - | - | - | 100% |
| T&H Garage ZigBee (mqtt) | Reported | **3h**, 1h | - | - | not armed | - | - | - | clock | 146 | **164.16** 173.35 | - | - | 38% |
| T&H Gefrierschrank Keller ZigBee (mqtt) | Reported | **55m**, 55m | - | - | not armed | - | - | - | clock | 300 | 95.09 **82.13** | - | - | 100% |
| T&H Gästeklo Zigbee (mqtt) | Reported | **3h**, 2h | - | - | not armed | - | - | - | clock | 259 | 240 **240** | - | - | 100% |
| T&H Hobbyraum ZigBee (mqtt) | Reported | 1h, **5h** | - | - | not armed | - | - | - | clock | 175 | **85.19** 113.67 | - | - | 100% |
| T&H Kinderbad Zigbee (mqtt) | Reported | **1h**, 1h | - | - | not armed | - | - | - | clock | 398 | **39.93** 69.32 | - | - | 100% |
| T&H Kostal Zigbee (mqtt) | Reported | **30m**, 30m | - | - | not armed | - | - | - | clock | 333 | 240 **240** | - | - | 100% |
| T&H Kühlschrank Draußen ZigBee (mqtt) | Reported | 35m, **43m** | - | - | not armed | - | - | - | clock | 393 | **72** 72.17 | - | - | 43% |
| T&H Kühlschrank Drinnen ZigBee (mqtt) | Reported | 33m, **45m** | - | - | not armed | - | - | - | clock | 347 | **49.86** 51.94 | - | - | 87% |
| T&H Kühlschrank Keller ZigBee (mqtt) | Reported | 18m, **28m** | - | - | not armed | - | - | - | clock | 948 | **77.07** 85.65 | - | - | 100% |
| T&H Terra LO (mqtt) | Reported | **30m**, 30m | - | - | not armed | - | - | - | clock | 473 | **92.95** 125.66 | - | - | 100% |
| T&H Terra LU (mqtt) | Reported | 30m, **30m** | - | - | not armed | - | - | - | clock | 370 | **82.9** 120.08 | - | - | 100% |
| T&H Terra RO (mqtt) | Reported | 30m, **30m** | - | - | not armed | - | - | - | clock | 402 | **77.78** 120.99 | - | - | 100% |
| T&H Terra RU (mqtt) | Reported | 30m, **30m** | - | - | not armed | - | - | - | clock | 356 | **103.69** 128 | - | - | 100% |
| T&H Waschküche ZigBee (mqtt) | Reported | 52m, **1h** | - | - | not armed | - | - | - | clock | 334 | 16.88 **11.98** | - | - | 100% |
| T&H Weinkeller ZigBee (mqtt) | Reported | **2h**, 2h | - | - | not armed | - | - | - | clock | 114 | 164.04 **160.57** | - | - | 56% |
| Tavascan (tibber) | Reported | 2m, **3m** | - | - | not armed | - | - | - | clock | 16230 | - | - | - | 67% |
| Terrarium Controller (mqtt) | Reported | 30m, **40m** | - | - | not armed | - | - | - | clock | 1225 | 39.15 **34.91** | - | - | - |
| Terrasse Tapo (frigate) | Reported | **2h**, 16s | - | - | not armed | - | - | - | clock | 57676 | - | - | - | - |
| Tibber Pulse+Bridge (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Tibber Pulse+Bridge \[local push\] (tibber_local) | Muted (BAT) | **43s**, 42s | - | - | not armed | - | - | - | clock | 1155555 | - | - | - | **0%** |
| Treppe LED Lichterkette Zigbee (mqtt) | Reported | **18m**, 8m | - | - | not armed | - | - | - | clock | 4096 | 195.99 **192.01** | - | - | - |
| Treppenhaus (mqtt) | Reported | 55m, **2h** | - | - | not armed | - | - | - | clock | 2938 | **88.11** 88.2 | - | - | 100% |
| Trockner & Waschmaschine Button (mqtt) | Reported | **8h**, 4h | - | - | not armed | - | - | - | clock | 30 | **164** 164.05 | - | - | 100% |
| Trockner (ha_washdata) | Reported | **23s**, 18s | - | - | not armed | - | - | - | clock | 97612 | - | - | - | - |
| Trockner (tasmota) | Reported | **38s**, 18s | - | - | not armed | - | - | - | clock | 65049 | **-57.98** -57.84 | - | - | - |
| Ugreen Nas (beszel_api) | Reported | **2m**, 74s | - | - | not armed | - | - | - | clock | 61750 | - | - | - | - |
| Umbrella Tree (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Ups0 (nut) | Reported | 12m, **12m** | - | - | not armed | - | - | - | clock | 15463 | - | - | - | 100% |
| US2000 (nut) | Reported | 48m, **56m** | - | - | not armed | - | - | - | clock | 852 | - | - | - | 100% |
| Vanilla Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Vanilla Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Variegated Giant Pothos (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Variegated ivy (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Variegated lance leaf pothos (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Variegated Peace Lily (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Velux WLR 160 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Velvet Cardboard Anthurium (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Velvet Leaf Philodendron (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Waschküche Fenster (mqtt) | Reported | **4h**, 4h | - | - | not armed | - | - | - | clock | 38 | 164.04 **160.1** | - | - | 100% |
| Waschmaschine (ha_washdata) | Reported | **23s**, 19s | - | - | not armed | - | - | - | clock | 110644 | - | - | - | - |
| Waschmaschine (tasmota) | Reported | **23s**, 21s | - | - | not armed | - | - | - | clock | 65054 | -59 **-59** | - | - | - |
| Watermeter (homewizard) | Reported | 41s, **44s** | - | - | not armed | - | - | - | clock | 77912 | - | - | - | - |
| Weeping Fig (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Weihnachtsbaum ZigBee (mqtt) | Reported | **17m**, 11m | - | - | not armed | - | - | - | clock | 8736 | 92.71 **66.28** | - | - | - |
| Whale fin snake plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| White IR Sender (mqtt) | Reported | **16h**, 8h | - | - | not armed | - | - | - | clock | 28 | **72** 132 | - | - | 100% |
| Wintergarten Plant Light (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Wintergarten Tür (mqtt) | Reported | **4h**, 2h | - | - | not armed | - | - | - | clock | 161 | 60.11 **53.76** | - | - | 100% |
| Wohnzimmer (tuya) | Reported | **18m**, 18m | - | - | not armed | - | - | - | clock | 16825 | - | - | - | - |
| Wohnzimmer Pflanzenlampe (mqtt) | Reported | **33m**, 16m | - | - | not armed | - | - | - | clock | 1908 | **56.61** 64.12 | - | - | - |
| ZbDongel M21 Router Garage (mqtt) | Reported | **6h**, 4h | - | - | not armed | - | - | - | clock | 92 | **156.21** 171.14 | - | - | - |
| ZbDongel M21 Router Gartenhaus (mqtt) | Reported | 1h, **3h** | - | - | not armed | - | - | - | clock | 176 | **88.78** 93.96 | - | - | - |
| Zirkulationspumpe ZigBee (mqtt) | Reported | **14m**, 9m | - | - | not armed | - | - | - | clock | 3768 | 70.26 **48.55** | - | - | - |
| Zz Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| Zz Zenzi (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |

348 watched devices.
