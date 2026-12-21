# Device Sentinel v0.31.12 Learned Statistics

Written 21 December 2026 at 16:05 (setup)

How to read this file: [The Diagnostic Reports](https://github.com/TheThinkingHome/device_sentinel/wiki/The-Diagnostic-Reports) on the Device Sentinel wiki.

All series read newest first. SIGNAL is each device's daily low, its time-weighted 5th percentile, over the last 30 days. A bad day, one whose low fell below that day's bad-day line, is ~~struck~~; the lowest day is **bold**; a rail-only day shows as a dash. ITS NORMAL and BAD-DAY LINE are today's, the figures the dashboard shows on the device's page: a link is weak on a day its low falls below the bad-day line. A warning sign at the front of the cell marks a device that spoke for three days and said nothing but the rail fill value: a stuck reading that shows as perfect signal and is the opposite, a near-certain fault worth a power cycle or a re-bind. BAT LEVEL is the daily battery level, with any reading at or below the low threshold **bold**. excl means signal-muted: still recorded, not judged.

STATUS is Reported (judged for everything) or Muted with the reason in parentheses: GLB global (all judgment off), BAT battery, SIG signal, FRZ freeze, UNAV unavailable. GLB shows alone; the section reasons combine, Muted (BAT, FRZ). A muted device keeps recording; muting suppresses judgment, not observation.

Rule: a device's freeze window is the shorter of two rhythms, plus the grace margin. TRIMMED is the **Trimmed Maximum**: of the last 14 days' longest gaps, the top 1 are ~~set aside~~ and the longest of the rest is the rhythm. k=1 once a device has 7 daily maxima; below that nothing is trimmed and the window basis is the plain maximum (too few samples to tell an outlier from the rhythm).

LOG-NORMAL is the **Log-Normal Percentile**: from a device's 28th day, over up to its last 42, it works on the logarithm of each day's longest gap, sets aside every day more than 2.5 spreads above or below the mean, again until none is, and takes the mean of the rest plus 1.2816 spreads, the 90th-percentile day; the spread never reads below 0.15. A firmware update, a battery change or a re-pair starts its days again. RULE IN USE names the shorter, with the days it read; WINDOW is the wait judgment uses. DAYS READ / SET ASIDE and TYPICAL / SPREAD are the Log-Normal Percentile's working: TYPICAL is the device's usual longest gap and SPREAD how far its days scatter around it, as a share.

Tunables: grace 300 s, storm 15 devices/2 s (exempt at 10/h), taint debounce 10 min + 10% of window, arming floor 7 days, judge on 14 days, keep 180 days.

## Devices With a Fault (24)

As of 21 December 2026 at 16:05. Every device with a fault, grouped by family. A duration is how long the fault had lasted when this was written. The tag is the problem list state: open, acknowledged (silenced from notifications, still shown here), or removed from the list by hand while the fault persists.

### Freeze

- **Ankleidezimmer Pflanzenlampe** (unavailable) for 20h [○ open]
- **esp32 c3 mini - goe22-controll** (never_reported) for 14h [○ open]
- **GX53 B1** (never_reported) for 14h [○ open]
- **GX53 B2** (never_reported) for 14h [○ open]
- **GX53 C1** (never_reported) for 14h [○ open]
- **GX53 C2** (never_reported) for 14h [○ open]
- **GX53 G1** (never_reported) for 14h [○ open]
- **GX53 G2** (never_reported) for 14h [○ open]
- **GX53 G3** (never_reported) for 14h [○ open]
- **GX53 G4** (never_reported) for 14h [○ open]
- **GX53 G5** (never_reported) for 14h [○ open]
- **GX53 S1** (never_reported) for 14h [○ open]
- **GX53 S2** (never_reported) for 14h [○ open]
- **GX53 SM1** (never_reported) for 14h [○ open]
- **GX53 SM2** (never_reported) for 14h [○ open]
- **GX53 SO1** (never_reported) for 14h [○ open]
- **GX53 SO2** (never_reported) for 14h [○ open]
- **GX53 SO3** (never_reported) for 14h [○ open]
- **GX53 SO4** (never_reported) for 14h [○ open]
- **Pool Pumpe** (never_reported) for 14h [○ open]
- **Smart Valve controller** (never_reported) for 14h [○ open]
- **Tibber Pulse+Bridge** (never_reported) for 14h [○ open]
- **Velux WLR 160** (never_reported) for 14h [○ open]
- **Wintergarten Plant Light** (never_reported) for 14h [○ open]

## Learned Statistics

| DEVICE (INTEGRATION) | STATUS | GAPS (K=1) | TRIMMED | LOG-NORMAL | RULE IN USE | WINDOW | DAYS READ / SET ASIDE | TYPICAL / SPREAD | CLOCK | EVENTS | SIGNAL | ITS NORMAL | BAD-DAY LINE | BAT LEVEL (floors alkaline 10% / lithium 20% / rechargeable 20%) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| AC Din Rail Switch (tuya_local) | Reported | 41s, **47s** | - | - | not armed | - | - | - | clock | 14370 | - | - | - | - |
| Aeotec Repeater 2 (mqtt) | Reported | 1h, **4h** | - | - | not armed | - | - | - | clock | 385 | **102.76** 120.22 | - | - | - |
| Alii Fig (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Alocasia boyceana (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Alocasia Dragons Breath (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Alocasia scalprum (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Aloe Vera (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Aloe Vera (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Amazonian Zebra Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Angel wings (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Angel wings (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Ankleidezimmer Pflanzenlampe (mqtt) | Reported | 8m, **17m** | - | - | not armed | - | - | - | clock | 4014 | **92.98** 107.01 | - | - | - |
| Aqara Vibration & Gilt Sensor (mqtt) | Reported | 2h, **2h** | - | - | not armed | - | - | - | clock | 451 | **20.99** 40.53 | - | - | 50% |
| Arrowhead plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 989 | - | - | - | - |
| Arrowhead plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Autos Tapo (frigate) | Reported | **34s**, 11s | - | - | not armed | - | - | - | clock | 67691 | - | - | - | - |
| Backofen (tasmota) | Reported | 33s, **7m** | - | - | not armed | - | - | - | clock | 79968 | **-52.77** -48.97 | - | - | - |
| Bad (tuya) | Reported | 49m, **53m** | - | - | not armed | - | - | - | clock | 13831 | - | - | - | - |
| Bad Fenster (mqtt) | Reported | **12h**, 5h | - | - | not armed | - | - | - | clock | 46 | 62.97 **36.2** | - | - | 100% |
| Bad Nachtlicht (mqtt) | Reported | **40m**, 30m | - | - | not armed | - | - | - | clock | 2643 | **45.38** 80.23 | - | - | - |
| Bad Spiegellicht (mqtt) | Reported | **11m**, 10m | - | - | not armed | - | - | - | clock | 4313 | **46.03** 47.42 | - | - | - |
| Battery 1 (esphome) | Reported | **67s**, 50s | - | - | not armed | - | - | - | clock | 149961 | - | - | - | 41% |
| Battery 2 (esphome) | Reported | **53s**, 44s | - | - | not armed | - | - | - | clock | 146924 | - | - | - | 33% |
| Battery Charge From Solar Dynamic Energy Cost (dynamic_energy_cost) | Reported | **1h**, 1h | - | - | not armed | - | - | - | clock | 7307 | - | - | - | - |
| Batwing Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Beetle Peperomia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Begonia Sinbad (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Bett Plug Left (mqtt) | Reported | **2m**, 86s | - | - | not armed | - | - | - | clock | 24960 | **98.96** 117.88 | - | - | - |
| Bett Plug Right (mqtt) | Reported | 89s, **2m** | - | - | not armed | - | - | - | clock | 24123 | **98.1** 116.94 | - | - | - |
| Bett Strip (mqtt) | Reported | 10m, **18m** | - | - | not armed | - | - | - | clock | 7170 | **86.76** 119.53 | - | - | - |
| Birdseye (frigate) | Reported | 5m, **9m** | - | - | not armed | - | - | - | clock | 747 | - | - | - | - |
| BKw (tasmota) | Reported | 53s, **71s** | - | - | not armed | - | - | - | clock | 52348 | **-62.98** -61.2 | - | - | - |
| Blue Oil Fern (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Blue Star Fern (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Blue Vanda (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Boiler (mqtt) | Reported | **56m**, 44m | - | - | not armed | - | - | - | clock | 1407 | 99.54 **89.04** | - | - | 91% |
| BookStack: Homeassistant Sync (bookstack_sync) | Reported | **2m** | - | - | not armed | - | - | - | clock | 469 | - | - | - | - |
| Brassidium orchid (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Button ZigBee (mqtt) | Reported | 1h, **4h** | - | - | not armed | - | - | - | clock | 70 | **57.78** 86.7 | - | - | 100% |
| Canna lily (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Chinese Evergreen (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Chinese Hibiscus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Chinese Money Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Claret Hoya (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Coleus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Coleus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Coleus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Coleus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Corn Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Croton (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Cryptanthus Bivittatus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Cryptanthus Zonatus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| CUPRA Tavascan (ELECTRIC_VEHICLES) (octopus_germany) | Reported | 5m, **5m** | - | - | not armed | - | - | - | clock | 2712 | - | - | - | 67% |
| Cupra Tavascan (vag_connect) | Reported | 9h, **16h** | - | - | not armed | - | - | - | seen | 1914 | - | - | - | 67% |
| D9 Max Gen 2 (dreame_vacuum) | Reported | **5m**, 5m | - | - | not armed | - | - | - | clock | 14024 | - | - | - | - |
| Dachfenster Wintergarten Links (mqtt) | Reported | 4h, **7h** | - | - | not armed | - | - | - | clock | 39 | 117.1 **112.28** | - | - | 100% |
| Dachfenster Wintergarten Rechts (mqtt) | Reported | 4h, **6h** | - | - | not armed | - | - | - | clock | 47 | 60.99 **44.68** | - | - | 100% |
| Dendrobium (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Dendrobium Berry Oda (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Desk Paludarium Links (mqtt) | Reported | 25m, **2h** | - | - | not armed | - | - | - | clock | 1267 | 67.38 **48.52** | - | - | - |
| Desk Paludarium Turm Links (mqtt) | Muted (UNAV) | 15m, **17m** | - | - | not armed | - | - | - | clock | 730 | 57.17 **44.56** | - | - | - |
| Desk Paludarium Turm Rechts (mqtt) | Muted (UNAV) | **15m**, 11m | - | - | not armed | - | - | - | clock | 1268 | 77.46 **76.92** | - | - | - |
| Dieffenbachia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Dieffenbachia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Dieffenbachia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Ding Dong Tapo (frigate) | Reported | **2h**, 30s | - | - | not armed | - | - | - | clock | 66705 | - | - | - | - |
| Doritaenopsis orchid (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Dove Orchid (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Dracaena pinguicula (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Duncan (tuya) | Reported | **5h**, 3h | - | - | not armed | - | - | - | clock | 2356 | - | - | - | - |
| Duncan Fenster (mqtt) | Reported | **11h**, 8h | - | - | not armed | - | - | - | clock | 40 | **108** 124 | - | - | 98% |
| Duncan Lichtschalter (mqtt) | Reported | 7m, **11m** | - | - | not armed | - | - | - | clock | 7530 | **97.28** 119.08 | - | - | - |
| Dunstabzugshaube (mqtt) | Reported | **3m**, 2m | - | - | not armed | - | - | - | clock | 28886 | 62.55 **60.36** | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Elephant ear (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Elephant ear (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Elephant ear (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Emerald Gem Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| EMQX Broker (mqtt) | Reported | **40s**, 37s | - | - | not armed | - | - | - | clock | 22415 | - | - | - | - |
| Enya Schreibtisch (mqtt) | Reported | 8m, **17m** | - | - | not armed | - | - | - | clock | 6091 | **100.3** 119.92 | - | - | - |
| Enyas Iphone (icloud3) | Reported | 59m, **59m** | - | - | not armed | - | - | - | clock | 57354 | - | - | - | - |
| esp32 c3 mini - bett nachtlicht (esphome) | Reported | **3m**, 2m | - | - | not armed | - | - | - | clock | 7190 | - | - | - | - |
| esp32 c3 mini - goe22-controll (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| esp32 c3 mini - large Paludarium (esphome) | Muted (UNAV) | **14h**, 30m | - | - | not armed | - | - | - | clock | 17164 | - | - | - | - |
| esp32 c3 mini - picture light (esphome) | Reported | 3m, **3m** | - | - | not armed | - | - | - | clock | 1950 | - | - | - | - |
| esp32 c3 mini - Treppenhaus (esphome) | Reported | 2m, **3m** | - | - | not armed | - | - | - | clock | 2045 | - | - | - | - |
| esp32 c3 zero - epever (esphome) | Reported | **82s**, 60s | - | - | not armed | - | - | - | clock | 16564 | - | - | - | - |
| esp32 c6 zero - paludarium (esphome) | Reported | 3m, **3m** | - | - | not armed | - | - | - | clock | 2453 | - | - | - | - |
| esp32 s3 zero - deye8k (esphome) | Reported | 2m, **3m** | - | - | not armed | - | - | - | clock | 7128 | -70.74 **-70.98** | - | - | - |
| Esszimmer Licht (mqtt) | Reported | 1h, **1h** | - | - | not armed | - | - | - | clock | 588 | **47.63** 52.11 | - | - | - |
| Esszimmer Tür (mqtt) | Reported | **2h**, 2h | - | - | not armed | - | - | - | clock | 363 | **56.19** 69.95 | - | - | 100% |
| Everything Presence Lite f1c0d0 (esphome) | Reported | **4h**, 2h | - | - | not armed | - | - | - | clock | 8643 | - | - | - | - |
| EZ1-M (apsystems) | Reported | **24s**, 23s | - | - | not armed | - | - | - | clock | 261885 | - | - | - | - |
| False Christmas cactus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| False Shamrock (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Felicity LiFePO4 (esphome) | Reported | **2m**, 2m | - | - | not armed | - | - | - | clock | 48590 | - | - | - | 37% |
| Fenster Licht Hinten ZigBee (mqtt) | Reported | 9m, **17m** | - | - | not armed | - | - | - | clock | 6059 | **96.96** 115.58 | - | - | - |
| Fenster Licht Keller (mqtt) | Reported | 21m, **26m** | - | - | not armed | - | - | - | clock | 2140 | **72.92** 84.6 | - | - | - |
| Fenster Licht Vorne ZigBee (mqtt) | Reported | **2m**, 2m | - | - | not armed | - | - | - | clock | 23313 | **60.77** 62.99 | - | - | - |
| Fernleaf philodendron (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Fernseher (mqtt) | Reported | 5m, **13m** | - | - | not armed | - | - | - | clock | 9049 | 64.9 **45.19** | - | - | - |
| Field maple (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Fishbone Cactus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Flamingo Lily (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Friendship Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Frigate (frigate) | Reported | **48s**, 11s | - | - | not armed | - | - | - | clock | 303086 | - | - | - | - |
| Gang Bewegung (mqtt) | Reported | **2h**, 47m | - | - | not armed | - | - | - | clock | 4683 | **144.14** 151.2 | - | - | 50% |
| Gang Bewegung Keller Tür (mqtt) | Reported | 3h, **4h** | - | - | not armed | - | - | - | clock | 1308 | 164.12 **162.75** | - | - | 100% |
| Ganglicht ZigBee LED (mqtt) | Reported | **3h**, 2h | - | - | not armed | - | - | - | clock | 846 | 140.01 **132.09** | - | - | - |
| Gangsteckdose (mqtt) | Reported | **21m**, 19m | - | - | not armed | - | - | - | clock | 634 | 143.58 **114.96** | - | - | - |
| Garage Door Controller (esphome) | Reported | 3m, **3m** | - | - | not armed | - | - | - | clock | 2083 | - | - | - | - |
| Garagedoor ZigBee (mqtt) | Reported | **5h**, 4h | - | - | not armed | - | - | - | clock | 168 | **151.11** 175.12 | - | - | 60.5% |
| Garagentor (tasmota) | Reported | **67s**, 61s | - | - | not armed | - | - | - | clock | 15599 | -73 **-73.02** | - | - | - |
| Gartenhaus Technik (mqtt) | Reported | 30m, **45m** | - | - | not armed | - | - | - | clock | 980 | **61.93** 105.68 | - | - | - |
| Gartenhaus USB Switch Zigbee (mqtt) | Reported | 34m, **3h** | - | - | not armed | - | - | - | clock | 794 | 88.87 **87.54** | - | - | - |
| Gefrierschrank (tasmota) | Reported | 63s, **63s** | - | - | not armed | - | - | - | clock | 20536 | **-62.74** -62.48 | - | - | - |
| go-eCharger 252682 (goecharger_mqtt) | Reported | 8s, **10s** | - | - | not armed | - | - | - | clock | 6400816 | **-65.96** -64.96 | - | - | - |
| go-eCharger 270862 (goecharger_mqtt) | Reported | 8s, **17s** | - | - | not armed | - | - | - | clock | 6634200 | -73.88 **-74.53** | - | - | - |
| Golden Pothos (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Grandis (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| GW1100A (ecowitt) | Reported | 67s, **2m** | - | - | not armed | - | - | - | clock | 78457 | - | - | - | - |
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
| Gästeklo Fenster (mqtt) | Reported | **6h**, 5h | - | - | not armed | - | - | - | clock | 79 | 152.21 **148.42** | - | - | 100% |
| HA Percyta (ha_percyta) | Reported | **34s**, 34s | - | - | not armed | - | - | - | clock | 7811 | - | - | - | - |
| Heizraum Lüfter Abluft (mqtt) | Reported | 9m, **14m** | - | - | not armed | - | - | - | clock | 4998 | 97.26 **88.89** | - | - | - |
| Heizraum Lüfter Zuluft (mqtt) | Reported | 7m, **7m** | - | - | not armed | - | - | - | clock | 7259 | **50.95** 52.92 | - | - | - |
| Heizraum Wasser Sensor ZigBee (mqtt) | Reported | **8h**, 2h | - | - | not armed | - | - | - | clock | 28 | 98.18 **92.29** | - | - | 100% |
| Heizung (mqtt) | Reported | **19m**, 10m | - | - | not armed | - | - | - | clock | 11456 | 162.97 **160.11** | - | - | - |
| Heizungsverteiler EG (mqtt) | Reported | **33s**, 31s | - | - | not armed | - | - | - | clock | 25743 | **106.74** 114.24 | - | - | - |
| Heizungsverteiler OG (mqtt) | Reported | **1h**, 51m | - | - | not armed | - | - | - | clock | 842 | **88.56** 88.6 | - | - | - |
| Herd CT Klemme Zigbee (mqtt) | Reported | **73s**, 65s | - | - | not armed | - | - | - | clock | 27169 | 31.09 **23.38** | - | - | - |
| Hobbyraum kleines Fenster (mqtt) | Reported | **12h**, 7h | - | - | not armed | - | - | - | clock | 14 | 128 **128** | - | - | 100% |
| Hobbyraum Technik (mqtt) | Reported | 18m, **22m** | - | - | not armed | - | - | - | clock | 2544 | **95.5** 112.07 | - | - | - |
| HomeAssistant (beszel_api) | Reported | **2m**, 74s | - | - | not armed | - | - | - | clock | 37340 | - | - | - | - |
| Hooker’s Pitcher Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Hoya (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Hoya fitchii (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| iCloud3 Integration (icloud3) | Reported | 44m, **44m** | - | - | not armed | - | - | - | clock | 44894 | - | - | - | - |
| Internet & Server (tasmota) | Reported | **4m**, 62s | - | - | not armed | - | - | - | clock | 18357 | **-61.56** -61 | - | - | - |
| Inverter (solarman) | Reported | **40s**, 35s | - | - | not armed | - | - | - | clock | 4388096 | - | - | - | 51% |
| Jewel alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Jewel alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Kaffeemaschine Philips (tasmota) | Reported | **65s**, 61s | - | - | not armed | - | - | - | clock | 21173 | -52.79 **-80.37** | - | - | - |
| Kaffeemaschine Solis (tasmota) | Reported | **62s**, 62s | - | - | not armed | - | - | - | clock | 22591 | -57.62 **-60.09** | - | - | - |
| Kallax Plant Light Zigbee (mqtt) | Reported | 23m, **37m** | - | - | not armed | - | - | - | clock | 964 | **82.32** 114.89 | - | - | - |
| Keller Tapo (frigate) | Reported | **34s**, 30s | - | - | not armed | - | - | - | clock | 66541 | - | - | - | - |
| Kinderbad (tuya) | Reported | **56m**, 55m | - | - | not armed | - | - | - | clock | 12806 | - | - | - | - |
| Kinderbad Fenster (mqtt) | Reported | **3h**, 2h | - | - | not armed | - | - | - | clock | 90 | 47.3 **10.03** | - | - | 100% |
| Kirkii Silver Blue (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Küche (tuya) | Reported | **17m**, 16m | - | - | not armed | - | - | - | clock | 17633 | - | - | - | - |
| Küche Wasser Sensor ZigBee (mqtt) | Reported | **6h**, 2h | - | - | not armed | - | - | - | clock | 36 | 60.57 **60.19** | - | - | 100% |
| Kühlschrank Draußen (tasmota) | Reported | **2m**, 63s | - | - | not armed | - | - | - | clock | 20390 | -67.88 **-67.94** | - | - | - |
| Kühlschrank Drinnen (tasmota) | Reported | 4m, **5m** | - | - | not armed | - | - | - | clock | 25213 | -77.72 **-82.22** | - | - | - |
| L10s Ultra Gen 3 (dreame_vacuum) | Reported | 5m, **9m** | - | - | not armed | - | - | - | clock | 11176 | - | - | - | - |
| Laceleaf Japanese Maple (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Lacy Rabbit's Foot Fern (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| LED Strip Local (tuya_local) | Reported | 36s, **45s** | - | - | not armed | - | - | - | clock | 7126 | - | - | - | - |
| LENOVO Lenovo TB-J606F (esphome) | Reported | **3m**, 2m | - | - | not armed | - | - | - | clock | 12137 | - | - | - | 41% |
| Mesh_24EB (cudy_router) | Reported | **2m**, 2m | - | - | not armed | - | - | - | clock | 29009 | - | - | - | - |
| Mesh_69F2 (cudy_router) | Reported | 3m, **3m** | - | - | not armed | - | - | - | clock | 13998 | - | - | - | - |
| MG MG4 ELECTRIC LSJWH4097RN105299 (mqtt) | Reported | **1 day**, 2m | - | - | not armed | - | - | - | clock | 1331 | - | - | - | 79.5% |
| Mikrowelle (mqtt) | Reported | **16m**, 7m | - | - | not armed | - | - | - | clock | 12748 | 127.39 **117.95** | - | - | - |
| Mistletoe Cactus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Money Tree (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Monstera (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Moth orchid (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Mother-in-law’s tongue (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Musa Dwarf Cavendish (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Müllsteckdose (mqtt) | Reported | 2h, **4h** | - | - | not armed | - | - | - | clock | 1067 | 74.87 **73.56** | - | - | - |
| Neoregelia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Nous Chair Sensor ZigBee (mqtt) | Reported | **8h**, 4h | - | - | not armed | - | - | - | clock | 21 | **118.72** 132 | - | - | 87% |
| O2 Router (mqtt) | Reported | 30s, **37s** | - | - | not armed | - | - | - | clock | 29448 | 244 **244** | - | - | - |
| Oncidium Tiny Twinkle 'Fragrance Fantasy' (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Orangina (tuya_local) | Reported | 36s, **3m** | - | - | not armed | - | - | - | clock | 7246 | - | - | - | - |
| Parlor Palm (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Phalenopsis 'Dora Blue' (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Phalenopsis Biondora (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Phalenopsis Hornglin Vicky 'variegata' (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Phalenopsis Odorion (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Phalenopsis Schilleriana x sib 'Prince' (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Philodendron (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Philodendron (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Philodendron (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Philodendron billietiae (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Philodendron campii (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Philodendron gigas (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Philodendron plowmanii (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Philodendron Subhastatum (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Pink Quill (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Pink Vanda (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Pitcher Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 989 | - | - | - | - |
| Pitcher Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 928 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 989 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 989 | - | - | - | - |
| Plant Tent (mqtt) | Reported | **13m**, 10m | - | - | not armed | - | - | - | clock | 8257 | **98.84** 112.21 | - | - | - |
| Plant Tent Fan (mqtt) | Reported | 31m, **47m** | - | - | not armed | - | - | - | clock | 823 | **91.88** 112.48 | - | - | - |
| Polka Dot Begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Polka dot begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Polka Dot Begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Ponytail Palm (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Pool Pumpe (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pool Temperature ZigBee (mqtt) | Reported | 1h, **1h** | - | - | not armed | - | - | - | clock | 189 | **90.67** 91.7 | - | - | 36% |
| Poolregenwasserpumpe (tuya_local) | Reported | 38s, **56s** | - | - | not armed | - | - | - | clock | 21954 | - | - | - | - |
| Porcelain Flower (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1172 | - | - | - | - |
| Rain Sun Flower (mqtt) | Reported | 14m, **5h** | - | - | not armed | - | - | - | clock | 9219 | **100.1** 119.25 | - | - | 90% |
| RaspberryPi (beszel_api) | Reported | **2m**, 74s | - | - | not armed | - | - | - | clock | 29872 | - | - | - | - |
| Raven ZZ (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Red Bristle Philodendron (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Regal_Planzen (mqtt) | Reported | **59m**, 40m | - | - | not armed | - | - | - | clock | 15090 | - | - | - | - |
| Regenwasserpumpe (tasmota) | Reported | **63s**, 62s | - | - | not armed | - | - | - | clock | 30285 | **-63.14** -59.91 | - | - | - |
| Renault Zoe (renault) | Reported | 8m, **12m** | - | - | not armed | - | - | - | clock | 4241 | - | - | - | 57% |
| Rex Begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Rice cactus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| rp2040-paludarium (esphome) | Muted (UNAV) | **14h**, 2m | - | - | not armed | - | - | - | clock | 3803 | - | - | - | - |
| Rubber Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Rubber Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Rubber Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| S3 Zero - Kallax Licht (esphome) | Reported | 3m, **3m** | - | - | not armed | - | - | - | clock | 1987 | - | - | - | - |
| s3-zero-lichtschranke (esphome) | Reported | **3m**, 2m | - | - | not armed | - | - | - | clock | 2916 | - | - | - | - |
| Sago Palm (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Samurai dwarf (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Samurai dwarf (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 928 | - | - | - | - |
| Satin Pothos (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Sauger (tasmota) | Reported | **2m**, 62s | - | - | not armed | - | - | - | clock | 53153 | -71.81 **-71.98** | - | - | - |
| scb (kostal_plenticore) | Reported | **19s**, 14s | - | - | not armed | - | - | - | clock | 313656 | - | - | - | - |
| Schlafzimmer Fenster (mqtt) | Reported | **4h**, 4h | - | - | not armed | - | - | - | clock | 65 | 88.83 **88.18** | - | - | 81% |
| Schlafzimmer Treppenbeleuchtung ZigBee (mqtt) | Reported | **20m**, 19m | - | - | not armed | - | - | - | clock | 5714 | 85.26 **44.47** | - | - | - |
| Schreibtisch Links (mqtt) | Reported | **2m**, 2m | - | - | not armed | - | - | - | clock | 25664 | 58.97 **54.83** | - | - | - |
| Schreibtisch Links Power Strip (mqtt) | Reported | 30m, **1h** | - | - | not armed | - | - | - | clock | 770 | **61.23** 95.78 | - | - | - |
| Schreibtisch Rechts (mqtt) | Reported | **2m**, 2m | - | - | not armed | - | - | - | clock | 23797 | **29.27** 40.01 | - | - | - |
| Schreibtisch Rechts Power Strip (mqtt) | Reported | 30m, **45m** | - | - | not armed | - | - | - | clock | 1014 | **34.35** 37.29 | - | - | - |
| Scindapsus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Sensation peace lily (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Server Plug (mqtt) | Reported | 13m, **20m** | - | - | not armed | - | - | - | clock | 3651 | 240 **240** | - | - | - |
| Shawn (sunseeker) | Reported | **9h**, 8h | - | - | not armed | - | - | - | clock | 375 | - | - | - | 92% |
| Silver Squill (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Silver Squill (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Smart Meter (mqtt) | Reported | **14s**, 11s | - | - | not armed | - | - | - | clock | 44834 | - | - | - | - |
| Smart Valve controller (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Snake plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Snake plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Snake plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Snake Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Snake plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Snake plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Solar Forecast Energy AI (solar_forecast_eai) | Reported | **31s**, 31s | - | - | not armed | - | - | - | clock | 408638 | - | - | - | - |
| Solar Forecast GPM (grid_price_monitor) | Reported | **5m**, 5m | - | - | not armed | - | - | - | clock | 9752 | - | - | - | - |
| Solar Forecast ML (solar_forecast_ml) | Reported | 30s, **31s** | - | - | not armed | - | - | - | clock | 118949 | - | - | - | - |
| Solar Forecast STATS (sfml_stats) | Reported | 18s, **19s** | - | - | not armed | - | - | - | clock | 50085 | - | - | - | - |
| Solar To Home Dynamic Energy Cost (dynamic_energy_cost) | Reported | **1h**, 1h | - | - | not armed | - | - | - | clock | 47489 | - | - | - | - |
| Soundmaster NR850 (infrared_remotes) | Muted (FRZ) | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Spider Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Spider Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Spülmaschine (ha_washdata) | Reported | 15s, **30s** | - | - | not armed | - | - | - | clock | 203520 | - | - | - | - |
| Spülmaschine (tasmota) | Reported | 15s, **3m** | - | - | not armed | - | - | - | clock | 119749 | -61 **-61** | - | - | - |
| Staghorn Fern (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Staghorn Fern (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Staghorn Fern (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Stephans Iphone (icloud3) | Reported | **58m**, 53m | - | - | not armed | - | - | - | clock | 19972 | - | - | - | - |
| Strimmer (esphome) | Reported | **43m**, 32m | - | - | not armed | - | - | - | clock | 1846 | - | - | - | - |
| String of Hearts (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| String of Pearls (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Striped Begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Striped Begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Sun Changing begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Sunlight Intensity (sunlight_intensity) | Reported | **10m**, 9m | - | - | not armed | - | - | - | clock | 2984 | - | - | - | - |
| T&H Bad ZigBee (mqtt) | Reported | 1h, **1h** | - | - | not armed | - | - | - | clock | 731 | 91.36 **89.02** | - | - | 100% |
| T&H Duncan Zigbee (mqtt) | Reported | **1h**, 1h | - | - | not armed | - | - | - | clock | 413 | 103.36 **55.51** | - | - | 100% |
| T&H Garage Gefrierschrank ZigBee (mqtt) | Reported | **15m**, 15m | - | - | not armed | - | - | - | clock | 699 | - | - | - | 100% |
| T&H Garage ZigBee (mqtt) | Reported | **3h**, 1h | - | - | not armed | - | - | - | clock | 176 | **164.16** 173.35 | - | - | 38% |
| T&H Gefrierschrank Keller ZigBee (mqtt) | Reported | **55m**, 55m | - | - | not armed | - | - | - | clock | 342 | 95.09 **82.13** | - | - | 100% |
| T&H Gästeklo Zigbee (mqtt) | Reported | **3h**, 2h | - | - | not armed | - | - | - | clock | 327 | 240 **240** | - | - | 100% |
| T&H Hobbyraum ZigBee (mqtt) | Reported | 1h, **5h** | - | - | not armed | - | - | - | clock | 209 | **85.19** 113.67 | - | - | 100% |
| T&H Kinderbad Zigbee (mqtt) | Reported | **1h**, 1h | - | - | not armed | - | - | - | clock | 465 | **39.93** 69.32 | - | - | 100% |
| T&H Kostal Zigbee (mqtt) | Reported | **30m**, 30m | - | - | not armed | - | - | - | clock | 405 | 240 **240** | - | - | 100% |
| T&H Kühlschrank Draußen ZigBee (mqtt) | Reported | 35m, **43m** | - | - | not armed | - | - | - | clock | 446 | **72** 72.17 | - | - | 43% |
| T&H Kühlschrank Drinnen ZigBee (mqtt) | Reported | 33m, **45m** | - | - | not armed | - | - | - | clock | 398 | **49.86** 51.94 | - | - | 87% |
| T&H Kühlschrank Keller ZigBee (mqtt) | Reported | 18m, **28m** | - | - | not armed | - | - | - | clock | 1089 | **77.07** 85.65 | - | - | 100% |
| T&H Terra LO (mqtt) | Reported | **30m**, 30m | - | - | not armed | - | - | - | clock | 550 | **92.95** 125.66 | - | - | 100% |
| T&H Terra LU (mqtt) | Reported | 30m, **30m** | - | - | not armed | - | - | - | clock | 430 | **82.9** 120.08 | - | - | 100% |
| T&H Terra RO (mqtt) | Reported | 30m, **30m** | - | - | not armed | - | - | - | clock | 476 | **77.78** 120.99 | - | - | 100% |
| T&H Terra RU (mqtt) | Reported | 30m, **30m** | - | - | not armed | - | - | - | clock | 415 | **103.69** 128 | - | - | 100% |
| T&H Waschküche ZigBee (mqtt) | Reported | 52m, **1h** | - | - | not armed | - | - | - | clock | 403 | 16.88 **11.98** | - | - | 100% |
| T&H Weinkeller ZigBee (mqtt) | Reported | **2h**, 2h | - | - | not armed | - | - | - | clock | 133 | 164.04 **160.57** | - | - | 56% |
| Tavascan (tibber) | Reported | 2m, **3m** | - | - | not armed | - | - | - | clock | 18645 | - | - | - | 67% |
| Terrarium Controller (mqtt) | Reported | 30m, **40m** | - | - | not armed | - | - | - | clock | 1503 | 39.15 **34.91** | - | - | - |
| Terrasse Tapo (frigate) | Reported | **2h**, 16s | - | - | not armed | - | - | - | clock | 66556 | - | - | - | - |
| Tibber Pulse+Bridge (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Tibber Pulse+Bridge \[local push\] (tibber_local) | Muted (BAT) | **43s**, 42s | - | - | not armed | - | - | - | clock | 1327419 | - | - | - | **0%** |
| Treppe LED Lichterkette Zigbee (mqtt) | Reported | **18m**, 8m | - | - | not armed | - | - | - | clock | 4890 | 195.99 **192.01** | - | - | - |
| Treppenhaus (mqtt) | Reported | 55m, **2h** | - | - | not armed | - | - | - | clock | 3591 | **88.11** 88.2 | - | - | 100% |
| Trockner & Waschmaschine Button (mqtt) | Reported | **8h**, 4h | - | - | not armed | - | - | - | clock | 32 | **164** 164.05 | - | - | 100% |
| Trockner (ha_washdata) | Reported | **23s**, 18s | - | - | not armed | - | - | - | clock | 117624 | - | - | - | - |
| Trockner (tasmota) | Reported | **38s**, 18s | - | - | not armed | - | - | - | clock | 75593 | **-57.98** -57.84 | - | - | - |
| Ugreen Nas (beszel_api) | Reported | **2m**, 74s | - | - | not armed | - | - | - | clock | 70946 | - | - | - | - |
| Umbrella Tree (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Ups0 (nut) | Reported | 12m, **12m** | - | - | not armed | - | - | - | clock | 17612 | - | - | - | 100% |
| US2000 (nut) | Reported | 48m, **56m** | - | - | not armed | - | - | - | clock | 976 | - | - | - | 100% |
| Vanilla Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Vanilla Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Variegated Giant Pothos (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Variegated ivy (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Variegated lance leaf pothos (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Variegated Peace Lily (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Velux WLR 160 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Velvet Cardboard Anthurium (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Velvet Leaf Philodendron (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Waschküche Fenster (mqtt) | Reported | **4h**, 4h | - | - | not armed | - | - | - | clock | 39 | 164.04 **160.1** | - | - | 100% |
| Waschmaschine (ha_washdata) | Reported | **23s**, 19s | - | - | not armed | - | - | - | clock | 140930 | - | - | - | - |
| Waschmaschine (tasmota) | Reported | **23s**, 21s | - | - | not armed | - | - | - | clock | 78976 | -59 **-59** | - | - | - |
| Watermeter (homewizard) | Reported | 41s, **44s** | - | - | not armed | - | - | - | clock | 89500 | - | - | - | - |
| Weeping Fig (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1050 | - | - | - | - |
| Weihnachtsbaum ZigBee (mqtt) | Reported | **17m**, 11m | - | - | not armed | - | - | - | clock | 11956 | 92.71 **66.28** | - | - | - |
| Whale fin snake plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| White IR Sender (mqtt) | Reported | **16h**, 8h | - | - | not armed | - | - | - | clock | 31 | **72** 132 | - | - | 100% |
| Wintergarten Plant Light (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Wintergarten Tür (mqtt) | Reported | **4h**, 2h | - | - | not armed | - | - | - | clock | 189 | 60.11 **53.76** | - | - | 100% |
| Wohnzimmer (tuya) | Reported | **18m**, 18m | - | - | not armed | - | - | - | clock | 19206 | - | - | - | - |
| Wohnzimmer Pflanzenlampe (mqtt) | Reported | **33m**, 16m | - | - | not armed | - | - | - | clock | 2274 | **56.61** 64.12 | - | - | - |
| ZbDongel M21 Router Garage (mqtt) | Reported | **6h**, 4h | - | - | not armed | - | - | - | clock | 111 | **156.21** 171.14 | - | - | - |
| ZbDongel M21 Router Gartenhaus (mqtt) | Reported | 1h, **3h** | - | - | not armed | - | - | - | clock | 206 | **88.78** 93.96 | - | - | - |
| Zirkulationspumpe ZigBee (mqtt) | Reported | **14m**, 9m | - | - | not armed | - | - | - | clock | 4375 | 70.26 **48.55** | - | - | - |
| Zz Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |
| Zz Zenzi (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 1111 | - | - | - | - |

347 watched devices.
