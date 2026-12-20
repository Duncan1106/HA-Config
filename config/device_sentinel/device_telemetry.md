# Device Sentinel v0.31.12 Learned Statistics

Written 21 December 2026 at 00:00 (manual)

How to read this file: [The Diagnostic Reports](https://github.com/TheThinkingHome/device_sentinel/wiki/The-Diagnostic-Reports) on the Device Sentinel wiki.

All series read newest first. SIGNAL is each device's daily low, its time-weighted 5th percentile, over the last 30 days. A bad day, one whose low fell below that day's bad-day line, is ~~struck~~; the lowest day is **bold**; a rail-only day shows as a dash. ITS NORMAL and BAD-DAY LINE are today's, the figures the dashboard shows on the device's page: a link is weak on a day its low falls below the bad-day line. A warning sign at the front of the cell marks a device that spoke for three days and said nothing but the rail fill value: a stuck reading that shows as perfect signal and is the opposite, a near-certain fault worth a power cycle or a re-bind. BAT LEVEL is the daily battery level, with any reading at or below the low threshold **bold**. excl means signal-muted: still recorded, not judged.

STATUS is Reported (judged for everything) or Muted with the reason in parentheses: GLB global (all judgment off), BAT battery, SIG signal, FRZ freeze, UNAV unavailable. GLB shows alone; the section reasons combine, Muted (BAT, FRZ). A muted device keeps recording; muting suppresses judgment, not observation.

Rule: a device's freeze window is the shorter of two rhythms, plus the grace margin. TRIMMED is the **Trimmed Maximum**: of the last 14 days' longest gaps, the top 1 are ~~set aside~~ and the longest of the rest is the rhythm. k=1 once a device has 7 daily maxima; below that nothing is trimmed and the window basis is the plain maximum (too few samples to tell an outlier from the rhythm).

LOG-NORMAL is the **Log-Normal Percentile**: from a device's 28th day, over up to its last 42, it works on the logarithm of each day's longest gap, sets aside every day more than 2.5 spreads above or below the mean, again until none is, and takes the mean of the rest plus 1.2816 spreads, the 90th-percentile day; the spread never reads below 0.15. A firmware update, a battery change or a re-pair starts its days again. RULE IN USE names the shorter, with the days it read; WINDOW is the wait judgment uses. DAYS READ / SET ASIDE and TYPICAL / SPREAD are the Log-Normal Percentile's working: TYPICAL is the device's usual longest gap and SPREAD how far its days scatter around it, as a share.

From Dec 20 15:07: 0 device(s) waited on the Trimmed Maximum and 0 on the Log-Normal Percentile at the fold; 0 frozen listing(s) were made under the Log-Normal Percentile, 0 of them by a device that spoke again before the Trimmed Maximum would have listed it.

Tunables: grace 300 s, storm 15 devices/2 s (exempt at 10/h), taint debounce 10 min + 10% of window, arming floor 7 days, judge on 14 days, keep 180 days.

## Devices With a Fault (3)

As of 21 December 2026 at 00:00. Every device with a fault, grouped by family. A duration is how long the fault had lasted when this was written. The tag is the problem list state: open, acknowledged (silenced from notifications, still shown here), or removed from the list by hand while the fault persists.

### Freeze

- **Ankleidezimmer Pflanzenlampe** (unavailable) for 4h [○ open]
- **Everything Presence Lite f1c0d0** (unavailable) for 11m [○ open]

### Battery

- **Battery 2** (20%) for 6m [○ open]

## Learned Statistics

| DEVICE (INTEGRATION) | STATUS | GAPS (K=1) | TRIMMED | LOG-NORMAL | RULE IN USE | WINDOW | DAYS READ / SET ASIDE | TYPICAL / SPREAD | CLOCK | EVENTS | SIGNAL | ITS NORMAL | BAD-DAY LINE | BAT LEVEL (floors alkaline 10% / lithium 20% / rechargeable 20%) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| AC Din Rail Switch (tuya_local) | Reported | 41s, **47s** | - | - | not armed | - | - | - | clock | 10662 | - | - | - | - |
| Aeotec Repeater 2 (mqtt) | Reported | 1h, **4h** | - | - | not armed | - | - | - | clock | 311 | **102.76** 120.22 | - | - | - |
| Alii Fig (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Alocasia boyceana (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Alocasia Dragons Breath (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Alocasia scalprum (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Aloe Vera (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Aloe Vera (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Amazonian Zebra Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Angel wings (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Angel wings (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Ankleidezimmer Pflanzenlampe (mqtt) | Reported | 8m, **17m** | - | - | not armed | - | - | - | clock | 4014 | **92.98** 107.01 | - | - | - |
| Aqara Vibration & Gilt Sensor (mqtt) | Reported | 2h, **2h** | - | - | not armed | - | - | - | clock | 343 | **20.99** 40.53 | - | - | 50% |
| Arrowhead plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 560 | - | - | - | - |
| Arrowhead plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Autos Tapo (frigate) | Reported | **34s**, 11s | - | - | not armed | - | - | - | clock | 49629 | - | - | - | - |
| Backofen (tasmota) | Reported | 33s, **7m** | - | - | not armed | - | - | - | clock | 61602 | **-52.77** -48.97 | - | - | - |
| Bad (tuya) | Reported | 49m, **53m** | - | - | not armed | - | - | - | clock | 8644 | - | - | - | - |
| Bad Fenster (mqtt) | Reported | **12h**, 5h | - | - | not armed | - | - | - | clock | 36 | 62.97 **36.2** | - | - | 100% |
| Bad Nachtlicht (mqtt) | Reported | **40m**, 30m | - | - | not armed | - | - | - | clock | 1737 | **45.38** 80.23 | - | - | - |
| Bad Spiegellicht (mqtt) | Reported | **11m**, 10m | - | - | not armed | - | - | - | clock | 3184 | **46.03** 47.42 | - | - | - |
| Battery 1 (esphome) | Reported | **67s**, 50s | - | - | not armed | - | - | - | clock | 106321 | - | - | - | 27% |
| Battery 2 (esphome) | Reported | **53s**, 44s | - | - | not armed | - | - | - | clock | 103202 | - | - | - | **20%** |
| Battery Charge From Solar Dynamic Energy Cost (dynamic_energy_cost) | Reported | **1h**, 1h | - | - | not armed | - | - | - | clock | 6822 | - | - | - | - |
| Batwing Alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Beetle Peperomia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Begonia Sinbad (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Bett Plug Left (mqtt) | Reported | **2m**, 86s | - | - | not armed | - | - | - | clock | 18919 | **98.96** 117.88 | - | - | - |
| Bett Plug Right (mqtt) | Reported | 89s, **2m** | - | - | not armed | - | - | - | clock | 18053 | **98.1** 116.94 | - | - | - |
| Bett Strip (mqtt) | Reported | 10m, **18m** | - | - | not armed | - | - | - | clock | 5192 | **86.76** 119.53 | - | - | - |
| Birdseye (frigate) | Reported | 5m, **9m** | - | - | not armed | - | - | - | clock | 554 | - | - | - | - |
| BKw (tasmota) | Reported | 53s, **71s** | - | - | not armed | - | - | - | clock | 38892 | **-62.98** -61.2 | - | - | - |
| Blue Oil Fern (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Blue Star Fern (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Blue Vanda (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Boiler (mqtt) | Reported | **56m**, 44m | - | - | not armed | - | - | - | clock | 1117 | 99.54 **89.04** | - | - | 91% |
| BookStack: Homeassistant Sync (bookstack_sync) | Reported | **2m** | - | - | not armed | - | - | - | clock | 469 | - | - | - | - |
| Brassidium orchid (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Button ZigBee (mqtt) | Reported | 1h, **4h** | - | - | not armed | - | - | - | clock | 58 | **57.78** 86.7 | - | - | 100% |
| Canna lily (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Chinese Evergreen (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Chinese Hibiscus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Chinese Money Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Claret Hoya (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Coleus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Coleus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Coleus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Coleus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Corn Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Croton (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Cryptanthus Bivittatus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Cryptanthus Zonatus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| CUPRA Tavascan (ELECTRIC_VEHICLES) (octopus_germany) | Reported | 5m, **5m** | - | - | not armed | - | - | - | clock | 2014 | - | - | - | 67% |
| Cupra Tavascan (vag_connect) | Reported | 9h, **16h** | - | - | not armed | - | - | - | seen | 1539 | - | - | - | 67% |
| D9 Max Gen 2 (dreame_vacuum) | Reported | **5m**, 5m | - | - | not armed | - | - | - | clock | 3442 | - | - | - | - |
| Dachfenster Wintergarten Links (mqtt) | Reported | 4h, **7h** | - | - | not armed | - | - | - | clock | 33 | 117.1 **112.28** | - | - | 100% |
| Dachfenster Wintergarten Rechts (mqtt) | Reported | 4h, **6h** | - | - | not armed | - | - | - | clock | 35 | 60.99 **44.68** | - | - | 100% |
| Dendrobium (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Dendrobium Berry Oda (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Desk Paludarium Links (mqtt) | Reported | 25m, **2h** | - | - | not armed | - | - | - | clock | 929 | 67.38 **48.52** | - | - | - |
| Desk Paludarium Turm Links (mqtt) | Muted (UNAV) | 15m, **17m** | - | - | not armed | - | - | - | clock | 522 | 57.17 **44.56** | - | - | - |
| Desk Paludarium Turm Rechts (mqtt) | Muted (UNAV) | **15m**, 11m | - | - | not armed | - | - | - | clock | 808 | 77.46 **76.92** | - | - | - |
| Dieffenbachia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Dieffenbachia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Dieffenbachia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Ding Dong Tapo (frigate) | Reported | **2h**, 30s | - | - | not armed | - | - | - | clock | 49034 | - | - | - | - |
| Doritaenopsis orchid (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Dove Orchid (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Dracaena pinguicula (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Duncan (tuya) | Reported | **5h**, 3h | - | - | not armed | - | - | - | clock | 1942 | - | - | - | - |
| Duncan Fenster (mqtt) | Reported | **11h**, 8h | - | - | not armed | - | - | - | clock | 28 | **108** 124 | - | - | 98% |
| Duncan Lichtschalter (mqtt) | Reported | 7m, **11m** | - | - | not armed | - | - | - | clock | 5475 | **97.28** 119.08 | - | - | - |
| Dunstabzugshaube (mqtt) | Reported | **3m**, 2m | - | - | not armed | - | - | - | clock | 22309 | 62.55 **60.36** | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Elephant ear (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Elephant ear (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Elephant ear (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Emerald Gem Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| EMQX Broker (mqtt) | Reported | **40s**, 37s | - | - | not armed | - | - | - | clock | 16631 | - | - | - | - |
| Enya Schreibtisch (mqtt) | Reported | 8m, **17m** | - | - | not armed | - | - | - | clock | 4759 | **100.3** 119.92 | - | - | - |
| Enyas Iphone (icloud3) | Reported | 59m, **59m** | - | - | not armed | - | - | - | clock | 45022 | - | - | - | - |
| esp32 c3 mini - bett nachtlicht (esphome) | Reported | **3m**, 2m | - | - | not armed | - | - | - | clock | 4471 | - | - | - | - |
| esp32 c3 mini - goe22-controll (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| esp32 c3 mini - large Paludarium (esphome) | Muted (UNAV) | **14h**, 30m | - | - | not armed | - | - | - | clock | 11952 | - | - | - | - |
| esp32 c3 mini - picture light (esphome) | Reported | 3m, **3m** | - | - | not armed | - | - | - | clock | 1427 | - | - | - | - |
| esp32 c3 mini - Treppenhaus (esphome) | Reported | 2m, **3m** | - | - | not armed | - | - | - | clock | 1517 | - | - | - | - |
| esp32 c3 zero - epever (esphome) | Reported | **82s**, 60s | - | - | not armed | - | - | - | clock | 12629 | - | - | - | - |
| esp32 c6 zero - paludarium (esphome) | Reported | 3m, **3m** | - | - | not armed | - | - | - | clock | 1818 | - | - | - | - |
| esp32 s3 zero - deye8k (esphome) | Reported | 2m, **3m** | - | - | not armed | - | - | - | clock | 5323 | -70.74 **-70.98** | - | - | - |
| Esszimmer Licht (mqtt) | Reported | 1h, **1h** | - | - | not armed | - | - | - | clock | 457 | **47.63** 52.11 | - | - | - |
| Esszimmer Tür (mqtt) | Reported | **2h**, 2h | - | - | not armed | - | - | - | clock | 284 | **56.19** 69.95 | - | - | 100% |
| Everything Presence Lite f1c0d0 (esphome) | Reported | **4h**, 2h | - | - | not armed | - | - | - | clock | 5489 | - | - | - | - |
| EZ1-M (apsystems) | Reported | **24s**, 23s | - | - | not armed | - | - | - | clock | 194640 | - | - | - | - |
| False Christmas cactus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| False Shamrock (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Felicity LiFePO4 (esphome) | Reported | **2m**, 2m | - | - | not armed | - | - | - | clock | 35581 | - | - | - | 23.5% |
| Fenster Licht Hinten ZigBee (mqtt) | Reported | 9m, **17m** | - | - | not armed | - | - | - | clock | 4753 | **96.96** 115.58 | - | - | - |
| Fenster Licht Keller (mqtt) | Reported | 21m, **26m** | - | - | not armed | - | - | - | clock | 1541 | **72.92** 84.6 | - | - | - |
| Fenster Licht Vorne ZigBee (mqtt) | Reported | **2m**, 2m | - | - | not armed | - | - | - | clock | 17474 | **60.77** 62.99 | - | - | - |
| Fernleaf philodendron (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Fernseher (mqtt) | Reported | 5m, **13m** | - | - | not armed | - | - | - | clock | 6467 | 64.9 **45.19** | - | - | - |
| Field maple (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Fishbone Cactus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Flamingo Lily (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Friendship Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Frigate (frigate) | Reported | **48s**, 11s | - | - | not armed | - | - | - | clock | 222229 | - | - | - | - |
| Gang Bewegung (mqtt) | Reported | **2h**, 47m | - | - | not armed | - | - | - | clock | 3761 | **144.14** 151.2 | - | - | 50% |
| Gang Bewegung Keller Tür (mqtt) | Reported | 3h, **4h** | - | - | not armed | - | - | - | clock | 1069 | 164.12 **162.75** | - | - | 100% |
| Ganglicht ZigBee LED (mqtt) | Reported | **3h**, 2h | - | - | not armed | - | - | - | clock | 642 | 140.01 **132.09** | - | - | - |
| Gangsteckdose (mqtt) | Reported | **21m**, 19m | - | - | not armed | - | - | - | clock | 520 | 143.58 **114.96** | - | - | - |
| Garage Door Controller (esphome) | Reported | 3m, **3m** | - | - | not armed | - | - | - | clock | 1586 | - | - | - | - |
| Garagedoor ZigBee (mqtt) | Reported | **5h**, 4h | - | - | not armed | - | - | - | clock | 119 | **151.11** 175.12 | - | - | 59.5% |
| Garagentor (tasmota) | Reported | **67s**, 61s | - | - | not armed | - | - | - | clock | 11521 | -73 **-73.02** | - | - | - |
| Gartenhaus Technik (mqtt) | Reported | 30m, **45m** | - | - | not armed | - | - | - | clock | 718 | **61.93** 105.68 | - | - | - |
| Gartenhaus USB Switch Zigbee (mqtt) | Reported | 34m, **3h** | - | - | not armed | - | - | - | clock | 554 | 88.87 **87.54** | - | - | - |
| Gefrierschrank (tasmota) | Reported | 63s, **63s** | - | - | not armed | - | - | - | clock | 15263 | **-62.74** -62.48 | - | - | - |
| go-eCharger 252682 (goecharger_mqtt) | Reported | 8s, **10s** | - | - | not armed | - | - | - | clock | 4748415 | **-65.96** -64.96 | - | - | - |
| go-eCharger 270862 (goecharger_mqtt) | Reported | 8s, **17s** | - | - | not armed | - | - | - | clock | 4920095 | -73.88 **-74.53** | - | - | - |
| Golden Pothos (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Grandis (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| GW1100A (ecowitt) | Reported | 67s, **2m** | - | - | not armed | - | - | - | clock | 58213 | - | - | - | - |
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
| Gästeklo Fenster (mqtt) | Reported | **6h**, 5h | - | - | not armed | - | - | - | clock | 65 | 152.21 **148.42** | - | - | 100% |
| HA Percyta (ha_percyta) | Reported | **34s**, 34s | - | - | not armed | - | - | - | clock | 5884 | - | - | - | - |
| Heizraum Lüfter Abluft (mqtt) | Reported | 9m, **14m** | - | - | not armed | - | - | - | clock | 3716 | 97.26 **88.89** | - | - | - |
| Heizraum Lüfter Zuluft (mqtt) | Reported | 7m, **7m** | - | - | not armed | - | - | - | clock | 5561 | **50.95** 52.92 | - | - | - |
| Heizraum Wasser Sensor ZigBee (mqtt) | Reported | **8h**, 2h | - | - | not armed | - | - | - | clock | 24 | 98.18 **92.29** | - | - | 100% |
| Heizung (mqtt) | Reported | **19m**, 10m | - | - | not armed | - | - | - | clock | 8557 | 162.97 **160.11** | - | - | - |
| Heizungsverteiler EG (mqtt) | Reported | **33s**, 31s | - | - | not armed | - | - | - | clock | 19060 | **106.74** 114.24 | - | - | - |
| Heizungsverteiler OG (mqtt) | Reported | **1h**, 51m | - | - | not armed | - | - | - | clock | 561 | **88.56** 88.6 | - | - | - |
| Herd CT Klemme Zigbee (mqtt) | Reported | **73s**, 65s | - | - | not armed | - | - | - | clock | 20033 | 31.09 **23.38** | - | - | - |
| Hobbyraum kleines Fenster (mqtt) | Reported | **12h**, 7h | - | - | not armed | - | - | - | clock | 12 | 128 **128** | - | - | 100% |
| Hobbyraum Technik (mqtt) | Reported | 18m, **22m** | - | - | not armed | - | - | - | clock | 1958 | **95.5** 112.07 | - | - | - |
| HomeAssistant (beszel_api) | Reported | **2m**, 74s | - | - | not armed | - | - | - | clock | 27700 | - | - | - | - |
| Hooker’s Pitcher Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Hoya (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Hoya fitchii (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| iCloud3 Integration (icloud3) | Reported | 44m, **44m** | - | - | not armed | - | - | - | clock | 22905 | - | - | - | - |
| Internet & Server (tasmota) | Reported | **4m**, 62s | - | - | not armed | - | - | - | clock | 13505 | **-61.56** -61 | - | - | - |
| Inverter (solarman) | Reported | **40s**, 35s | - | - | not armed | - | - | - | clock | 3251348 | - | - | - | 35% |
| Jewel alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Jewel alocasia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Kaffeemaschine Philips (tasmota) | Reported | **65s**, 61s | - | - | not armed | - | - | - | clock | 15723 | -52.79 **-80.37** | - | - | - |
| Kaffeemaschine Solis (tasmota) | Reported | **62s**, 62s | - | - | not armed | - | - | - | clock | 17139 | -57.62 **-60.09** | - | - | - |
| Kallax Plant Light Zigbee (mqtt) | Reported | 23m, **37m** | - | - | not armed | - | - | - | clock | 711 | **82.32** 114.89 | - | - | - |
| Keller Tapo (frigate) | Reported | **34s**, 30s | - | - | not armed | - | - | - | clock | 48760 | - | - | - | - |
| Kinderbad (tuya) | Reported | **56m**, 55m | - | - | not armed | - | - | - | clock | 8536 | - | - | - | - |
| Kinderbad Fenster (mqtt) | Reported | **3h**, 2h | - | - | not armed | - | - | - | clock | 70 | 47.3 **10.03** | - | - | 100% |
| Kirkii Silver Blue (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Küche (tuya) | Reported | **17m**, 16m | - | - | not armed | - | - | - | clock | 12362 | - | - | - | - |
| Küche Wasser Sensor ZigBee (mqtt) | Reported | **6h**, 2h | - | - | not armed | - | - | - | clock | 30 | 60.57 **60.19** | - | - | 100% |
| Kühlschrank Draußen (tasmota) | Reported | **2m**, 63s | - | - | not armed | - | - | - | clock | 15147 | -67.88 **-67.94** | - | - | - |
| Kühlschrank Drinnen (tasmota) | Reported | 4m, **5m** | - | - | not armed | - | - | - | clock | 18766 | -77.72 **-82.22** | - | - | - |
| L10s Ultra Gen 3 (dreame_vacuum) | Reported | 5m, **9m** | - | - | not armed | - | - | - | clock | 10820 | - | - | - | - |
| Laceleaf Japanese Maple (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Lacy Rabbit's Foot Fern (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| LED Strip Local (tuya_local) | Reported | 36s, **45s** | - | - | not armed | - | - | - | clock | 5289 | - | - | - | - |
| LENOVO Lenovo TB-J606F (esphome) | Reported | **3m**, 2m | - | - | not armed | - | - | - | clock | 8863 | - | - | - | 41% |
| Mesh_24EB (cudy_router) | Reported | **2m**, 2m | - | - | not armed | - | - | - | clock | 20556 | - | - | - | - |
| Mesh_69F2 (cudy_router) | Reported | 3m, **3m** | - | - | not armed | - | - | - | clock | 10381 | - | - | - | - |
| MG MG4 ELECTRIC LSJWH4097RN105299 (mqtt) | Reported | **1 day**, 2m | - | - | not armed | - | - | - | clock | 571 | - | - | - | 90% |
| Mikrowelle (mqtt) | Reported | **16m**, 7m | - | - | not armed | - | - | - | clock | 8955 | 127.39 **117.95** | - | - | - |
| Mistletoe Cactus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Money Tree (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Monstera (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Moth orchid (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Mother-in-law’s tongue (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Musa Dwarf Cavendish (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Müllsteckdose (mqtt) | Reported | 2h, **4h** | - | - | not armed | - | - | - | clock | 901 | 74.87 **73.56** | - | - | - |
| Neoregelia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Nous Chair Sensor ZigBee (mqtt) | Reported | **8h**, 4h | - | - | not armed | - | - | - | clock | 16 | **118.72** 132 | - | - | 87% |
| O2 Router (mqtt) | Reported | 30s, **37s** | - | - | not armed | - | - | - | clock | 20920 | 244 **244** | - | - | - |
| Oncidium Tiny Twinkle 'Fragrance Fantasy' (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Orangina (tuya_local) | Reported | 36s, **3m** | - | - | not armed | - | - | - | clock | 5366 | - | - | - | - |
| Parlor Palm (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Phalenopsis 'Dora Blue' (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Phalenopsis Biondora (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Phalenopsis Hornglin Vicky 'variegata' (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Phalenopsis Odorion (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Phalenopsis Schilleriana x sib 'Prince' (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Philodendron (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Philodendron (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Philodendron (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Philodendron billietiae (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Philodendron campii (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Philodendron gigas (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Philodendron plowmanii (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Philodendron Subhastatum (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Pink Quill (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Pink Vanda (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Pitcher Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 560 | - | - | - | - |
| Pitcher Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 558 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 560 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 560 | - | - | - | - |
| Plant Tent (mqtt) | Reported | **13m**, 10m | - | - | not armed | - | - | - | clock | 6288 | **98.84** 112.21 | - | - | - |
| Plant Tent Fan (mqtt) | Reported | 31m, **47m** | - | - | not armed | - | - | - | clock | 651 | **91.88** 112.48 | - | - | - |
| Polka Dot Begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Polka dot begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Polka Dot Begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Ponytail Palm (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Pool Pumpe (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pool Temperature ZigBee (mqtt) | Reported | 1h, **1h** | - | - | not armed | - | - | - | clock | 139 | **90.67** 91.7 | - | - | 36% |
| Poolregenwasserpumpe (tuya_local) | Reported | 38s, **56s** | - | - | not armed | - | - | - | clock | 16305 | - | - | - | - |
| Porcelain Flower (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 566 | - | - | - | - |
| Rain Sun Flower (mqtt) | Reported | 14m, **5h** | - | - | not armed | - | - | - | clock | 6684 | **100.1** 119.25 | - | - | 90% |
| RaspberryPi (beszel_api) | Reported | **2m**, 74s | - | - | not armed | - | - | - | clock | 22160 | - | - | - | - |
| Raven ZZ (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Red Bristle Philodendron (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Regal_Planzen (mqtt) | Reported | **59m**, 40m | - | - | not armed | - | - | - | clock | 10891 | - | - | - | - |
| Regenwasserpumpe (tasmota) | Reported | **63s**, 62s | - | - | not armed | - | - | - | clock | 22624 | **-63.14** -59.91 | - | - | - |
| Renault Zoe (renault) | Reported | 8m, **12m** | - | - | not armed | - | - | - | clock | 3135 | - | - | - | 74% |
| Rex Begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Rice cactus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| rp2040-paludarium (esphome) | Muted (UNAV) | **14h**, 2m | - | - | not armed | - | - | - | clock | 2888 | - | - | - | - |
| Rubber Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Rubber Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Rubber Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| S3 Zero - Kallax Licht (esphome) | Reported | 3m, **3m** | - | - | not armed | - | - | - | clock | 1460 | - | - | - | - |
| s3-zero-lichtschranke (esphome) | Reported | **3m**, 2m | - | - | not armed | - | - | - | clock | 2095 | - | - | - | - |
| Sago Palm (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Samurai dwarf (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Samurai dwarf (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 558 | - | - | - | - |
| Satin Pothos (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Sauger (tasmota) | Reported | **2m**, 62s | - | - | not armed | - | - | - | clock | 36752 | -71.81 **-71.98** | - | - | - |
| scb (kostal_plenticore) | Reported | **19s**, 14s | - | - | not armed | - | - | - | clock | 232750 | - | - | - | - |
| Schlafzimmer Fenster (mqtt) | Reported | **4h**, 4h | - | - | not armed | - | - | - | clock | 52 | 88.83 **88.18** | - | - | 81% |
| Schlafzimmer Treppenbeleuchtung ZigBee (mqtt) | Reported | **20m**, 19m | - | - | not armed | - | - | - | clock | 3961 | 85.26 **44.47** | - | - | - |
| Schreibtisch Links (mqtt) | Reported | **2m**, 2m | - | - | not armed | - | - | - | clock | 19402 | 58.97 **54.83** | - | - | - |
| Schreibtisch Links Power Strip (mqtt) | Reported | 30m, **1h** | - | - | not armed | - | - | - | clock | 585 | **61.23** 95.78 | - | - | - |
| Schreibtisch Rechts (mqtt) | Reported | **2m**, 2m | - | - | not armed | - | - | - | clock | 17680 | **29.27** 40.01 | - | - | - |
| Schreibtisch Rechts Power Strip (mqtt) | Reported | 30m, **45m** | - | - | not armed | - | - | - | clock | 752 | **34.35** 37.29 | - | - | - |
| Scindapsus (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Sensation peace lily (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Server Plug (mqtt) | Reported | 13m, **20m** | - | - | not armed | - | - | - | clock | 2459 | 240 **240** | - | - | - |
| Shawn (sunseeker) | Reported | **9h**, 8h | - | - | not armed | - | - | - | clock | 240 | - | - | - | 92% |
| Silver Squill (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Silver Squill (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Smart Meter (mqtt) | Reported | **14s**, 11s | - | - | not armed | - | - | - | clock | 33265 | - | - | - | - |
| Smart Tank 7000 series (hp_printer) | Muted (UNAV) | **13h**, 70s | - | - | not armed | - | - | - | clock | 19639 | - | - | - | - |
| Smart Valve controller (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Snake plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Snake plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Snake plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Snake Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Snake plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Snake plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Solar Forecast Energy AI (solar_forecast_eai) | Reported | **31s**, 31s | - | - | not armed | - | - | - | clock | 303588 | - | - | - | - |
| Solar Forecast GPM (grid_price_monitor) | Reported | **5m**, 5m | - | - | not armed | - | - | - | clock | 7243 | - | - | - | - |
| Solar Forecast ML (solar_forecast_ml) | Reported | 30s, **31s** | - | - | not armed | - | - | - | clock | 85975 | - | - | - | - |
| Solar Forecast STATS (sfml_stats) | Reported | 18s, **19s** | - | - | not armed | - | - | - | clock | 37168 | - | - | - | - |
| Solar To Home Dynamic Energy Cost (dynamic_energy_cost) | Reported | **1h**, 1h | - | - | not armed | - | - | - | clock | 30802 | - | - | - | - |
| Soundmaster NR850 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Spider Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Spider Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Spülmaschine (ha_washdata) | Reported | 15s, **30s** | - | - | not armed | - | - | - | clock | 138543 | - | - | - | - |
| Spülmaschine (tasmota) | Reported | 15s, **3m** | - | - | not armed | - | - | - | clock | 83107 | -61 **-61** | - | - | - |
| Staghorn Fern (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Staghorn Fern (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Staghorn Fern (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Stephans Iphone (icloud3) | Reported | **58m**, 53m | - | - | not armed | - | - | - | clock | 16496 | - | - | - | - |
| Strimmer (esphome) | Reported | **43m**, 32m | - | - | not armed | - | - | - | clock | 1303 | - | - | - | - |
| String of Hearts (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| String of Pearls (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Striped Begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Striped Begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Sun Changing begonia (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Sunlight Intensity (sunlight_intensity) | Reported | **10m**, 9m | - | - | not armed | - | - | - | clock | 2212 | - | - | - | - |
| T&H Bad ZigBee (mqtt) | Reported | 1h, **1h** | - | - | not armed | - | - | - | clock | 572 | 91.36 **89.02** | - | - | 100% |
| T&H Duncan Zigbee (mqtt) | Reported | **1h**, 1h | - | - | not armed | - | - | - | clock | 318 | 103.36 **55.51** | - | - | 100% |
| T&H Garage Gefrierschrank ZigBee (mqtt) | Reported | **15m**, 15m | - | - | not armed | - | - | - | clock | 519 | - | - | - | 100% |
| T&H Garage ZigBee (mqtt) | Reported | **3h**, 1h | - | - | not armed | - | - | - | clock | 124 | **164.16** 173.35 | - | - | 38% |
| T&H Gefrierschrank Keller ZigBee (mqtt) | Reported | **55m**, 55m | - | - | not armed | - | - | - | clock | 253 | 95.09 **82.13** | - | - | 100% |
| T&H Gästeklo Zigbee (mqtt) | Reported | **3h**, 2h | - | - | not armed | - | - | - | clock | 237 | 240 **240** | - | - | 100% |
| T&H Hobbyraum ZigBee (mqtt) | Reported | 1h, **5h** | - | - | not armed | - | - | - | clock | 146 | **85.19** 113.67 | - | - | 100% |
| T&H Kinderbad Zigbee (mqtt) | Reported | **1h**, 1h | - | - | not armed | - | - | - | clock | 329 | **39.93** 69.32 | - | - | 100% |
| T&H Kostal Zigbee (mqtt) | Reported | **30m**, 30m | - | - | not armed | - | - | - | clock | 300 | 240 **240** | - | - | 100% |
| T&H Kühlschrank Draußen ZigBee (mqtt) | Reported | 35m, **43m** | - | - | not armed | - | - | - | clock | 332 | **72** 72.17 | - | - | 43.5% |
| T&H Kühlschrank Drinnen ZigBee (mqtt) | Reported | 33m, **45m** | - | - | not armed | - | - | - | clock | 311 | **49.86** 51.94 | - | - | 87% |
| T&H Kühlschrank Keller ZigBee (mqtt) | Reported | 18m, **28m** | - | - | not armed | - | - | - | clock | 811 | **77.07** 85.65 | - | - | 100% |
| T&H Terra LO (mqtt) | Reported | **30m**, 30m | - | - | not armed | - | - | - | clock | 425 | **92.95** 125.66 | - | - | 100% |
| T&H Terra LU (mqtt) | Reported | 30m, **30m** | - | - | not armed | - | - | - | clock | 325 | **82.9** 120.08 | - | - | 100% |
| T&H Terra RO (mqtt) | Reported | 30m, **30m** | - | - | not armed | - | - | - | clock | 356 | **77.78** 120.99 | - | - | 100% |
| T&H Terra RU (mqtt) | Reported | 30m, **30m** | - | - | not armed | - | - | - | clock | 313 | **103.69** 128 | - | - | 100% |
| T&H Waschküche ZigBee (mqtt) | Reported | 52m, **1h** | - | - | not armed | - | - | - | clock | 292 | 16.88 **11.98** | - | - | 100% |
| T&H Weinkeller ZigBee (mqtt) | Reported | **2h**, 2h | - | - | not armed | - | - | - | clock | 99 | 164.04 **160.57** | - | - | 56% |
| Tavascan (tibber) | Reported | 2m, **3m** | - | - | not armed | - | - | - | clock | 13840 | - | - | - | 67% |
| Terrarium Controller (mqtt) | Reported | 30m, **40m** | - | - | not armed | - | - | - | clock | 1095 | 39.15 **34.91** | - | - | - |
| Terrasse Tapo (frigate) | Reported | **2h**, 16s | - | - | not armed | - | - | - | clock | 48913 | - | - | - | - |
| Tibber Pulse+Bridge (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Tibber Pulse+Bridge \[local push\] (tibber_local) | Muted (BAT) | **43s**, 42s | - | - | not armed | - | - | - | clock | 987678 | - | - | - | **0%** |
| Treppe LED Lichterkette Zigbee (mqtt) | Reported | **18m**, 8m | - | - | not armed | - | - | - | clock | 3634 | 195.99 **192.01** | - | - | - |
| Treppenhaus (mqtt) | Reported | 55m, **2h** | - | - | not armed | - | - | - | clock | 2778 | **88.11** 88.2 | - | - | 100% |
| Trockner & Waschmaschine Button (mqtt) | Reported | **8h**, 4h | - | - | not armed | - | - | - | clock | 26 | **164** 164.05 | - | - | 100% |
| Trockner (ha_washdata) | Reported | **23s**, 18s | - | - | not armed | - | - | - | clock | 83204 | - | - | - | - |
| Trockner (tasmota) | Reported | **38s**, 18s | - | - | not armed | - | - | - | clock | 55449 | **-57.98** -57.84 | - | - | - |
| Ugreen Nas (beszel_api) | Reported | **2m**, 74s | - | - | not armed | - | - | - | clock | 52630 | - | - | - | - |
| Umbrella Tree (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Ups0 (nut) | Reported | 12m, **12m** | - | - | not armed | - | - | - | clock | 13111 | - | - | - | 100% |
| US2000 (nut) | Reported | 48m, **56m** | - | - | not armed | - | - | - | clock | 724 | - | - | - | 100% |
| Vanilla Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Vanilla Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Variegated Giant Pothos (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Variegated ivy (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Variegated lance leaf pothos (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Variegated Peace Lily (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Velux WLR 160 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Velvet Cardboard Anthurium (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Velvet Leaf Philodendron (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Waschküche Fenster (mqtt) | Reported | **4h**, 4h | - | - | not armed | - | - | - | clock | 35 | 164.04 **160.1** | - | - | 100% |
| Waschmaschine (ha_washdata) | Reported | **23s**, 19s | - | - | not armed | - | - | - | clock | 94316 | - | - | - | - |
| Waschmaschine (tasmota) | Reported | **23s**, 21s | - | - | not armed | - | - | - | clock | 55454 | -59 **-59** | - | - | - |
| Watermeter (homewizard) | Reported | 41s, **44s** | - | - | not armed | - | - | - | clock | 66420 | - | - | - | - |
| Weeping Fig (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 562 | - | - | - | - |
| Weihnachtsbaum ZigBee (mqtt) | Reported | **17m**, 11m | - | - | not armed | - | - | - | clock | 7264 | 92.71 **66.28** | - | - | - |
| Whale fin snake plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| White IR Sender (mqtt) | Reported | **16h**, 8h | - | - | not armed | - | - | - | clock | 27 | **72** 132 | - | - | 100% |
| Wintergarten Plant Light (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Wintergarten Tür (mqtt) | Reported | **4h**, 2h | - | - | not armed | - | - | - | clock | 157 | 60.11 **53.76** | - | - | 100% |
| Wohnzimmer (tuya) | Reported | **18m**, 18m | - | - | not armed | - | - | - | clock | 14401 | - | - | - | - |
| Wohnzimmer Pflanzenlampe (mqtt) | Reported | **33m**, 16m | - | - | not armed | - | - | - | clock | 1687 | **56.61** 64.12 | - | - | - |
| ZbDongel M21 Router Garage (mqtt) | Reported | **6h**, 4h | - | - | not armed | - | - | - | clock | 79 | **156.21** 171.14 | - | - | - |
| ZbDongel M21 Router Gartenhaus (mqtt) | Reported | 1h, **3h** | - | - | not armed | - | - | - | clock | 144 | **88.78** 93.96 | - | - | - |
| Zirkulationspumpe ZigBee (mqtt) | Reported | **14m**, 9m | - | - | not armed | - | - | - | clock | 3319 | 70.26 **48.55** | - | - | - |
| Zz Plant (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Zz Zenzi (planta) | Reported | 9m, **9m** | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |

348 watched devices.
