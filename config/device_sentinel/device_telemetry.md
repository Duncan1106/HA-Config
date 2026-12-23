# Device Sentinel v0.31.12 Learned Statistics

Written 24 December 2026 at 00:00 (manual)

How to read this file: [The Diagnostic Reports](https://github.com/TheThinkingHome/device_sentinel/wiki/The-Diagnostic-Reports) on the Device Sentinel wiki.

All series read newest first. SIGNAL is each device's daily low, its time-weighted 5th percentile, over the last 30 days. A bad day, one whose low fell below that day's bad-day line, is ~~struck~~; the lowest day is **bold**; a rail-only day shows as a dash. ITS NORMAL and BAD-DAY LINE are today's, the figures the dashboard shows on the device's page: a link is weak on a day its low falls below the bad-day line. A warning sign at the front of the cell marks a device that spoke for three days and said nothing but the rail fill value: a stuck reading that shows as perfect signal and is the opposite, a near-certain fault worth a power cycle or a re-bind. BAT LEVEL is the daily battery level, with any reading at or below the low threshold **bold**. excl means signal-muted: still recorded, not judged.

STATUS is Reported (judged for everything) or Muted with the reason in parentheses: GLB global (all judgment off), BAT battery, SIG signal, FRZ freeze, UNAV unavailable. GLB shows alone; the section reasons combine, Muted (BAT, FRZ). A muted device keeps recording; muting suppresses judgment, not observation.

Rule: a device's freeze window is the shorter of two rhythms, plus the grace margin. TRIMMED is the **Trimmed Maximum**: of the last 14 days' longest gaps, the top 1 are ~~set aside~~ and the longest of the rest is the rhythm. k=1 once a device has 7 daily maxima; below that nothing is trimmed and the window basis is the plain maximum (too few samples to tell an outlier from the rhythm).

LOG-NORMAL is the **Log-Normal Percentile**: from a device's 28th day, over up to its last 42, it works on the logarithm of each day's longest gap, sets aside every day more than 2.5 spreads above or below the mean, again until none is, and takes the mean of the rest plus 1.2816 spreads, the 90th-percentile day; the spread never reads below 0.15. A firmware update, a battery change or a re-pair starts its days again. RULE IN USE names the shorter, with the days it read; WINDOW is the wait judgment uses. DAYS READ / SET ASIDE and TYPICAL / SPREAD are the Log-Normal Percentile's working: TYPICAL is the device's usual longest gap and SPREAD how far its days scatter around it, as a share.

From Dec 23 16:54: 0 device(s) waited on the Trimmed Maximum and 0 on the Log-Normal Percentile at the fold; 0 frozen listing(s) were made under the Log-Normal Percentile, 0 of them by a device that spoke again before the Trimmed Maximum would have listed it.

Tunables: grace 300 s, storm 15 devices/2 s (exempt at 10/h), taint debounce 10 min + 10% of window, arming floor 7 days, judge on 14 days, keep 180 days.

## Devices With a Fault (24)

As of 24 December 2026 at 00:00. Every device with a fault, grouped by family. A duration is how long the fault had lasted when this was written. The tag is the problem list state: open, acknowledged (silenced from notifications, still shown here), or removed from the list by hand while the fault persists.

### Freeze

- **esp32 c3 mini - goe22-controll** (unavailable) for 14h [○ open]
- **GX53 B1** (unavailable) for 4h [○ open]
- **GX53 B2** (unavailable) for 4h [○ open]
- **GX53 C1** (unavailable) for 4h [○ open]
- **GX53 C2** (unavailable) for 4h [○ open]
- **GX53 G1** (unavailable) for 3h [○ open]
- **GX53 G2** (unavailable) for 3h [○ open]
- **GX53 G3** (unavailable) for 3h [○ open]
- **GX53 G4** (unavailable) for 3h [○ open]
- **GX53 G5** (unavailable) for 3h [○ open]
- **GX53 S1** (unavailable) for 3h [○ open]
- **GX53 S2** (unavailable) for 3h [○ open]
- **GX53 SM1** (unavailable) for 4h [○ open]
- **GX53 SM2** (unavailable) for 4h [○ open]
- **GX53 SO1** (unavailable) for 4h [○ open]
- **GX53 SO2** (unavailable) for 4h [○ open]
- **GX53 SO3** (unavailable) for 4h [○ open]
- **GX53 SO4** (unavailable) for 4h [○ open]
- **Pool Pumpe** (never_reported) for 2 days 22h [○ open]
- **Smart Valve controller** (never_reported) for 2 days 22h [○ open]
- **Tibber Pulse+Bridge** (never_reported) for 2 days 22h [○ open]
- **Velux WLR 160** (never_reported) for 2 days 22h [○ open]
- **Wintergarten Plant Light** (never_reported) for 2 days 22h [○ open]

### Battery

- **Battery 2** (16%) for 1h [○ open]

## Learned Statistics

| DEVICE (INTEGRATION) | STATUS | GAPS (K=1) | TRIMMED | LOG-NORMAL | RULE IN USE | WINDOW | DAYS READ / SET ASIDE | TYPICAL / SPREAD | CLOCK | EVENTS | SIGNAL | ITS NORMAL | BAD-DAY LINE | BAT LEVEL (floors alkaline 10% / lithium 20% / rechargeable 20%) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| AC Din Rail Switch (tuya_local) | Reported | 34s, 36s, 39s, 41s, **47s** | - | - | not armed | - | - | - | clock | 27260 | - | - | - | - |
| Aeotec Repeater 2 (mqtt) | Reported | 2h, 58m, 2h, 1h, **4h** | - | - | not armed | - | - | - | clock | 749 | 97.8 **97.02** 113.48 102.76 120.22 | 108.1 | 72.0 | - |
| Ankleidezimmer Pflanzenlampe (mqtt) | Reported | 14m, 17m, 14m, **20m**, 19m | - | - | not armed | - | - | - | clock | 10425 | 124.01 81.42 93.03 85.26 **44.47** | 83.3 | 8.5 | - |
| Aqara Vibration & Gilt Sensor (mqtt) | Reported | 1h, 1h, 1h, 2h, **2h** | - | - | not armed | - | - | - | clock | 857 | 81.61 72.67 36.58 **20.99** 40.53 | 38.6 | -36.6 | 50% |
| Autos Tapo (frigate) | Reported | 39s, **40s**, 39s, 34s, 11s | - | - | not armed | - | - | - | clock | 130978 | - | - | - | - |
| Backofen (tasmota) | Reported | 19s, 31s, 22s, 33s, **7m** | - | - | not armed | - | - | - | clock | 148226 | -46.82 **-53.48** -46.55 -52.77 -48.97 | -50.9 | -62.2 | - |
| Bad (tuya) | Reported | 48m, **2h**, 23m, 49m, 53m | - | - | not armed | - | - | - | clock | 26089 | - | - | - | - |
| Bad Fenster (mqtt) | Reported | 8h, 7h, 7h, **12h**, 5h | - | - | not armed | - | - | - | clock | 110 | **32.43** 38.3 44.23 62.97 36.2 | 41.3 | -0.9 | 100% |
| Bad Nachtlicht (mqtt) | Reported | 52m, 1h, **2h**, 40m, 30m | - | - | not armed | - | - | - | clock | 5168 | 55.7 53.63 66.3 **45.38** 80.23 | 60.0 | 7.2 | - |
| Bad Spiegellicht (mqtt) | Reported | 20m, **50m**, 10m, 11m, 10m | - | - | not armed | - | - | - | clock | 8287 | **43.75** 46.82 43.93 46.03 47.42 | 46.4 | 21.4 | - |
| Battery 1 (esphome) | Reported | 34s, 54s, 51s, **67s**, 50s | - | - | not armed | - | - | - | clock | 279962 | - | - | - | 26% |
| Battery 2 (esphome) | Reported | 73s, 72s, **74s**, 53s, 44s | - | - | not armed | - | - | - | clock | 274124 | - | - | - | **16%** |
| Battery Charge From Solar Dynamic Energy Cost (dynamic_energy_cost) | Reported | 1h, **1h**, 1h, 1h, 1h | - | - | not armed | - | - | - | clock | 15688 | - | - | - | - |
| Bett Plug Left (mqtt) | Reported | 88s, 74s, **2m**, 2m, 86s | - | - | not armed | - | - | - | clock | 47533 | **93.37** 123.22 110.22 98.96 117.88 | 114.0 | 77.6 | - |
| Bett Plug Right (mqtt) | Reported | 2m, 2m, **3m**, 89s, 2m | - | - | not armed | - | - | - | clock | 45890 | **86.28** 114.5 108.12 98.1 116.94 | 111.3 | 82.2 | - |
| Bett Strip (mqtt) | Reported | 12m, 12m, 9m, 10m, **18m** | - | - | not armed | - | - | - | clock | 13505 | **80.31** 118.26 90.16 86.76 119.53 | 104.2 | 43.1 | - |
| Birdseye (frigate) | Reported | 5m, 6m, 6m, 5m, **9m** | - | - | not armed | - | - | - | clock | 1417 | - | - | - | - |
| BKw (tasmota) | Reported | 52s, 41s, 53s, 53s, **71s** | - | - | not armed | - | - | - | clock | 100515 | -62.63 **-63.77** -63.02 -62.98 -61.2 | -63.0 | -69.0 | - |
| Boiler (mqtt) | Reported | 39m, 45m, **57m**, 56m, 44m | - | - | not armed | - | - | - | clock | 2736 | 92.05 91.41 106.72 99.54 **89.04** | 95.5 | 67.5 | 91% |
| BookStack: Homeassistant Sync (bookstack_sync) | Reported | **3 days**, 2m | - | - | not armed | - | - | - | clock | 938 | - | - | - | - |
| Button ZigBee (mqtt) | Reported | 2h, 2h, **5h**, 1h, 4h | - | - | not armed | - | - | - | clock | 134 | **54.13** 57.49 77.38 57.78 86.7 | 67.6 | 17.0 | 100% |
| CUPRA Tavascan (ELECTRIC_VEHICLES) (octopus_germany) | Reported | **6m**, 5m, 4m, 5m, 5m | - | - | not armed | - | - | - | clock | 5138 | - | - | - | 47% |
| Cupra Tavascan (vag_connect) | Reported | **23h**, 14h, 20h, 9h, 16h | - | - | not armed | - | - | - | seen | 3030 | - | - | - | 47% |
| D9 Max Gen 2 (dreame_vacuum) | Reported | **7m**, 6m, 6m, 5m, 5m | - | - | not armed | - | - | - | clock | 16670 | - | - | - | - |
| Dachfenster Wintergarten Links (mqtt) | Reported | 4h, 4h, 4h, 4h, **7h** | - | - | not armed | - | - | - | clock | 84 | 115.84 **76.49** 86.48 117.1 112.28 | 99.4 | 31.1 | 100% |
| Dachfenster Wintergarten Rechts (mqtt) | Reported | 5h, 4h, 4h, 4h, **6h** | - | - | not armed | - | - | - | clock | 94 | 56.18 72.01 56.56 60.99 **44.68** | 58.8 | 19.6 | 100% |
| Desk Paludarium Links (mqtt) | Reported | 25m, 1h, 1h, 25m, **2h** | - | - | not armed | - | - | - | clock | 2364 | 74.7 **40.01** 71.37 67.38 48.52 | 58.0 | 6.0 | - |
| Desk Paludarium Turm Links (mqtt) | Muted (UNAV) | 15m, 15m, **19m**, 15m, 17m | - | - | not armed | - | - | - | clock | 1198 | 24.27 **24** 48.3 57.17 44.56 | 46.4 | -2.2 | - |
| Desk Paludarium Turm Rechts (mqtt) | Muted (UNAV) | 15m, 10m, **15m**, 15m, 11m | - | - | not armed | - | - | - | clock | 2011 | 106.37 78.02 **48.88** 77.46 76.92 | 77.2 | 27.7 | - |
| Ding Dong Tapo (frigate) | Reported | 39s, 40s, 39s, **2h**, 30s | - | - | not armed | - | - | - | clock | 129150 | - | - | - | - |
| Duncan (tuya) | Reported | 4h, 3h, **6h**, 5h, 3h | - | - | not armed | - | - | - | clock | 5480 | - | - | - | - |
| Duncan Fenster (mqtt) | Reported | 9h, 11h, 6h, **11h**, 8h | - | - | not armed | - | - | - | clock | 72 | 135.74 128.2 **44.72** 108 124 | 116.0 | -17.9 | 98% |
| Duncan Lichtschalter (mqtt) | Reported | 11m, **14m**, 7m, 7m, 11m | - | - | not armed | - | - | - | clock | 13761 | 88.3 101.79 **86.23** 97.28 119.08 | 99.5 | 52.2 | - |
| Dunstabzugshaube (mqtt) | Reported | **4m**, 2m, 3m, 3m, 2m | - | - | not armed | - | - | - | clock | 54833 | **59.82** 62.14 62.59 62.55 60.36 | 62.3 | 37.3 | - |
| EMQX Broker (mqtt) | Reported | 37s, 39s, 33s, **40s**, 37s | - | - | not armed | - | - | - | clock | 42511 | - | - | - | - |
| Enya Schreibtisch (mqtt) | Reported | 10m, 18m, **20m**, 8m, 17m | - | - | not armed | - | - | - | clock | 11378 | **91.93** 121.57 111.05 100.3 119.92 | 115.5 | 81.6 | - |
| Enyas Iphone (icloud3) | Reported | **59m**, 59m, 52m, 59m, 59m | - | - | not armed | - | - | - | clock | 121348 | - | - | - | - |
| esp32 c3 mini - bett nachtlicht (esphome) | Reported | 2m, 2m, 2m, **3m**, 2m | - | - | not armed | - | - | - | clock | 14540 | - | - | - | - |
| esp32 c3 mini - goe22-controll (mqtt) | Reported | 2m, **3m** | - | - | not armed | - | - | - | clock | 1702 | - | - | - | - |
| esp32 c3 mini - large Paludarium (esphome) | Muted (UNAV) | 14h, 14h, 14h, **14h**, 30m | - | - | not armed | - | - | - | clock | 29929 | - | - | - | - |
| esp32 c3 mini - picture light (esphome) | Reported | 2m, **3m**, 3m, 3m, 3m | - | - | not armed | - | - | - | clock | 3832 | - | - | - | - |
| esp32 c3 mini - Treppenhaus (esphome) | Reported | 2m, 2m, 2m, 2m, **3m** | - | - | not armed | - | - | - | clock | 3943 | - | - | - | - |
| esp32 c3 zero - epever (esphome) | Reported | 89s, 68s, **2m**, 82s, 60s | - | - | not armed | - | - | - | clock | 32013 | - | - | - | - |
| esp32 c6 zero - paludarium (esphome) | Reported | 4m, **11m**, 2m, 3m, 3m | - | - | not armed | - | - | - | clock | 5219 | **-74.35** -53.96 | - | - | - |
| esp32 s3 zero - deye8k (esphome) | Reported | 2m, 3m, 2m, 2m, **3m** | - | - | not armed | - | - | - | clock | 14834 | **-72** -71 -71 -70.74 -70.98 | -71.0 | -77.0 | - |
| Esszimmer Licht (mqtt) | Reported | 24m, 1h, **2h**, 1h, 1h | - | - | not armed | - | - | - | clock | 1195 | 45.08 **44.06** 45.7 47.63 52.11 | 46.7 | 21.7 | - |
| Esszimmer Tür (mqtt) | Reported | **5h**, 4h, 4h, 2h, 2h | - | - | not armed | - | - | - | clock | 836 | 65.41 64.06 66.27 **56.19** 69.95 | 65.2 | 40.2 | 75% |
| Everything Presence Lite f1c0d0 (esphome) | Reported | 4h, 2h, 2h, **4h**, 2h | - | - | not armed | - | - | - | clock | 26037 | - | - | - | - |
| EZ1-M (apsystems) | Reported | 23s, 19s, 23s, **24s**, 23s | - | - | not armed | - | - | - | clock | 498570 | - | - | - | - |
| Felicity LiFePO4 (esphome) | Reported | 2m, 2m, 2m, **2m**, 2m | - | - | not armed | - | - | - | clock | 91198 | - | - | - | 21% |
| Fenster Licht Hinten ZigBee (mqtt) | Reported | 17m, 15m, **23m**, 9m, 17m | - | - | not armed | - | - | - | clock | 11350 | **94.18** 122.7 108.58 96.96 115.58 | 112.1 | 74.1 | - |
| Fenster Licht Keller (mqtt) | Reported | 10m, 10m, 19m, 21m, **26m** | - | - | not armed | - | - | - | clock | 4237 | **71.31** 75.21 72.73 72.92 84.6 | 74.1 | 49.1 | - |
| Fenster Licht Vorne ZigBee (mqtt) | Reported | 2m, 2m, 2m, **2m**, 2m | - | - | not armed | - | - | - | clock | 45439 | 62.19 64.1 64.7 **60.77** 62.99 | 63.5 | 38.5 | - |
| Fernseher (mqtt) | Reported | 4m, 5m, 3m, 5m, **13m** | - | - | not armed | - | - | - | clock | 17933 | 48.62 55.99 69.79 64.9 **45.19** | 60.4 | 23.0 | - |
| Frigate (frigate) | Reported | 47s, 48s, **48s**, 48s, 11s | - | - | not armed | - | - | - | clock | 584101 | - | - | - | - |
| Gang Bewegung (mqtt) | Reported | 2h, 1h, **2h**, 2h, 47m | - | - | not armed | - | - | - | clock | 9089 | 156.1 156.13 152.1 **144.14** 151.2 | 151.6 | 126.6 | 50% |
| Gang Bewegung Keller Tür (mqtt) | Reported | 4h, 3h, 4h, 3h, **4h** | - | - | not armed | - | - | - | clock | 2612 | **156.07** 160.12 168 164.12 162.75 | 163.4 | 138.4 | 100% |
| Ganglicht ZigBee LED (mqtt) | Reported | 1h, 2h, 2h, **3h**, 2h | - | - | not armed | - | - | - | clock | 1199 | 132.68 135.99 134.73 140.01 **132.09** | 135.4 | 110.4 | - |
| Gangsteckdose (mqtt) | Reported | 19m, 19m, 20m, **21m**, 19m | - | - | not armed | - | - | - | clock | 1418 | 141.39 152.55 152.72 143.58 **114.96** | 148.1 | 86.2 | - |
| Garage Door Controller (esphome) | Reported | 3m, **3m**, 3m, 3m, 3m | - | - | not armed | - | - | - | clock | 3782 | - | - | - | - |
| Garagedoor ZigBee (mqtt) | Reported | **7h**, 5h, 4h, 5h, 4h | - | - | not armed | - | - | - | clock | 302 | 147.98 151.99 **128.81** 151.11 175.12 | 151.6 | 86.0 | 59.5% |
| Garagentor (tasmota) | Reported | 2m, 2m, **2m**, 67s, 61s | - | - | not armed | - | - | - | clock | 29495 | -70.57 -71.46 **-74.94** -73 -73.02 | -73.0 | -79.0 | - |
| Gartenhaus Technik (mqtt) | Reported | 30m, 30m, 30m, 30m, **45m** | - | - | not armed | - | - | - | clock | 2069 | **2.55** 47.66 29.43 61.93 105.68 | 54.8 | -57.8 | - |
| Gartenhaus USB Switch Zigbee (mqtt) | Reported | 27m, 27m, 27m, 34m, **3h** | - | - | not armed | - | - | - | clock | 1618 | 93.09 **77.94** 84.52 88.87 87.54 | 86.0 | 61.0 | - |
| Gefrierschrank (tasmota) | Reported | 63s, 63s, **64s**, 63s, 63s | - | - | not armed | - | - | - | clock | 38928 | -61.68 **-62.91** -62.01 -62.74 -62.48 | -62.6 | -68.6 | - |
| go-eCharger 252682 (goecharger_mqtt) | Reported | 6s, 8s, 9s, 8s, **10s** | - | - | not armed | - | - | - | clock | 12238091 | -64.03 **-66.41** -65.05 -65.96 -64.96 | -65.5 | -71.5 | - |
| go-eCharger 270862 (goecharger_mqtt) | Reported | 5s, 8s, 8s, 8s, **17s** | - | - | not armed | - | - | - | clock | 12555903 | -74.66 **-75.24** -74.41 -73.88 -74.53 | -74.5 | -80.5 | - |
| GW1100A (ecowitt) | Reported | 67s, 67s, 63s, 67s, **2m** | - | - | not armed | - | - | - | clock | 150989 | - | - | - | - |
| GX53 B1 (tuya) | Reported | **1s** | - | - | not armed | - | - | - | clock | 12 | - | - | - | - |
| GX53 B2 (tuya) | Reported | **1s** | - | - | not armed | - | - | - | clock | 12 | - | - | - | - |
| GX53 C1 (tuya) | Reported | **1s** | - | - | not armed | - | - | - | clock | 12 | - | - | - | - |
| GX53 C2 (tuya) | Reported | **1s** | - | - | not armed | - | - | - | clock | 12 | - | - | - | - |
| GX53 G1 (tuya) | Reported | **12m**, 9m | - | - | not armed | - | - | - | clock | 54 | - | - | - | - |
| GX53 G2 (tuya) | Reported | **11m**, 9m | - | - | not armed | - | - | - | clock | 54 | - | - | - | - |
| GX53 G3 (tuya) | Reported | **12m**, 9m | - | - | not armed | - | - | - | clock | 54 | - | - | - | - |
| GX53 G4 (tuya) | Reported | **12m**, 9m | - | - | not armed | - | - | - | clock | 54 | - | - | - | - |
| GX53 G5 (tuya) | Reported | **12m**, 9m | - | - | not armed | - | - | - | clock | 54 | - | - | - | - |
| GX53 S1 (tuya) | Reported | **12m**, 9m | - | - | not armed | - | - | - | clock | 54 | - | - | - | - |
| GX53 S2 (tuya) | Reported | **12m**, 9m | - | - | not armed | - | - | - | clock | 54 | - | - | - | - |
| GX53 SM1 (tuya) | Reported | **1s** | - | - | not armed | - | - | - | clock | 12 | - | - | - | - |
| GX53 SM2 (tuya) | Reported | **1s** | - | - | not armed | - | - | - | clock | 12 | - | - | - | - |
| GX53 SO1 (tuya) | Reported | **1s** | - | - | not armed | - | - | - | clock | 12 | - | - | - | - |
| GX53 SO2 (tuya) | Reported | **1s** | - | - | not armed | - | - | - | clock | 12 | - | - | - | - |
| GX53 SO3 (tuya) | Reported | **1s** | - | - | not armed | - | - | - | clock | 12 | - | - | - | - |
| GX53 SO4 (tuya) | Reported | **1s** | - | - | not armed | - | - | - | clock | 12 | - | - | - | - |
| Gästeklo Fenster (mqtt) | Reported | 6h, 6h, 5h, **6h**, 5h | - | - | not armed | - | - | - | clock | 120 | 160 152.07 156 152.21 **148.42** | 152.1 | 127.1 | 100% |
| HA Percyta (ha_percyta) | Reported | 45s, **57s**, 47s, 34s, 34s | - | - | not armed | - | - | - | clock | 14693 | - | - | - | - |
| Heizraum Lüfter Abluft (mqtt) | Reported | 11m, 9m, 9m, 9m, **14m** | - | - | not armed | - | - | - | clock | 10726 | 92.39 92.03 107.19 97.26 **88.89** | 94.6 | 66.9 | - |
| Heizraum Lüfter Zuluft (mqtt) | Reported | 6m, **9m**, 6m, 7m, 7m | - | - | not armed | - | - | - | clock | 13593 | 60.55 50.18 **50.03** 50.95 52.92 | 50.6 | 25.6 | - |
| Heizraum Wasser Sensor ZigBee (mqtt) | Reported | 6h, 4h, **12h**, 8h, 2h | - | - | not armed | - | - | - | clock | 64 | 85.49 **85.3** 105.08 98.18 92.29 | 95.2 | 66.0 | 100% |
| Heizung (mqtt) | Reported | 14m, 11m, 12m, **19m**, 10m | - | - | not armed | - | - | - | clock | 21971 | ~~**102.36**~~ 158.36 166.05 162.97 160.11 | 161.5 | 136.5 | - |
| Heizungsverteiler EG (mqtt) | Reported | 40s, 47s, **47s**, 33s, 31s | - | - | not armed | - | - | - | clock | 51141 | **96.37** 97.12 115.95 106.74 114.24 | 110.5 | 80.8 | - |
| Heizungsverteiler OG (mqtt) | Reported | 1h, **2h**, 1h, 1h, 51m | - | - | not armed | - | - | - | clock | 2291 | **84.8** 88.84 88.22 88.56 88.6 | 88.6 | 63.6 | - |
| Herd CT Klemme Zigbee (mqtt) | Reported | 67s, 62s, 69s, **73s**, 65s | - | - | not armed | - | - | - | clock | 51389 | 31.64 30.51 **20.79** 31.09 23.38 | 26.9 | 1.9 | - |
| Hobbyraum kleines Fenster (mqtt) | Reported | **13h**, 9h, 9h, 12h, 7h | - | - | not armed | - | - | - | clock | 35 | ~~**72.26**~~ 113.38 120.8 128 128 | 124.4 | 99.4 | 100% |
| Hobbyraum Technik (mqtt) | Reported | 34m, 21m, **45m**, 18m, 22m | - | - | not armed | - | - | - | clock | 4866 | ~~**75.82**~~ 105.58 108.71 95.5 112.07 | 107.1 | 82.1 | - |
| HomeAssistant (beszel_api) | Reported | 87s, 64s, 63s, **2m**, 74s | - | - | not armed | - | - | - | clock | 70820 | - | - | - | - |
| iCloud3 Integration (icloud3) | Reported | **45m**, 45m, 45m, 44m, 44m | - | - | not armed | - | - | - | clock | 90692 | - | - | - | - |
| Internet & Server (tasmota) | Reported | 62s, 63s, 62s, **4m**, 62s | - | - | not armed | - | - | - | clock | 35541 | -61.01 -60.33 -60.02 **-61.56** -61 | -60.7 | -66.7 | - |
| Inverter (solarman) | Reported | **45s**, 28s, 35s, 40s, 35s | - | - | not armed | - | - | - | clock | 8339799 | - | - | - | 33% |
| Kaffeemaschine Philips (tasmota) | Reported | 62s, 64s, **66s**, 65s, 61s | - | - | not armed | - | - | - | clock | 39211 | -50.68 -50.93 -51.71 -52.79 **-80.37** | -52.2 | -101.8 | - |
| Kaffeemaschine Solis (tasmota) | Reported | 60s, 62s, 62s, **62s**, 62s | - | - | not armed | - | - | - | clock | 43109 | -59.21 -57.97 -58.77 -57.62 **-60.09** | -58.4 | -64.4 | - |
| Kallax Plant Light Zigbee (mqtt) | Reported | 23m, **47m**, 28m, 23m, 37m | - | - | not armed | - | - | - | clock | 1879 | 57.89 **56** 57.06 82.32 114.89 | 69.7 | -26.3 | - |
| Keller Tapo (frigate) | Reported | 39s, **40s**, 39s, 34s, 30s | - | - | not armed | - | - | - | clock | 128011 | - | - | - | - |
| Kinderbad (tuya) | Reported | **1h**, 1h, 52m, 56m, 55m | - | - | not armed | - | - | - | clock | 23494 | - | - | - | - |
| Kinderbad Fenster (mqtt) | Reported | 2h, **4h**, 4h, 3h, 2h | - | - | not armed | - | - | - | clock | 162 | 116.64 49.57 65.04 47.3 **10.03** | 48.4 | -32.4 | 100% |
| Küche (tuya) | Reported | 17m, 15m, **22m**, 17m, 16m | - | - | not armed | - | - | - | clock | 33678 | - | - | - | - |
| Küche Wasser Sensor ZigBee (mqtt) | Reported | 4h, 3h, 6h, **6h**, 2h | - | - | not armed | - | - | - | clock | 82 | 64.02 64.02 65.54 60.57 **60.19** | 62.3 | 37.3 | 100% |
| Kühlschrank Draußen (tasmota) | Reported | 62s, 63s, 66s, **2m**, 63s | - | - | not armed | - | - | - | clock | 38749 | **-72.01** -68.18 -68.13 -67.88 -67.94 | -68.0 | -74.0 | - |
| Kühlschrank Drinnen (tasmota) | Reported | 4m, 4m, 4m, 4m, **5m** | - | - | not armed | - | - | - | clock | 48416 | -73.77 -73.87 -77.11 -77.72 **-82.22** | -77.4 | -89.3 | - |
| L10s Ultra Gen 3 (dreame_vacuum) | Reported | 8m, 6m, 6m, 5m, **9m** | - | - | not armed | - | - | - | clock | 37567 | - | - | - | - |
| LED Strip Local (tuya_local) | Reported | 35s, 35s, 37s, 36s, **45s** | - | - | not armed | - | - | - | clock | 13521 | - | - | - | - |
| LENOVO Lenovo TB-J606F (esphome) | Reported | 2m, 2m, 2m, **3m**, 2m | - | - | not armed | - | - | - | clock | 24237 | - | - | - | 44% |
| Mesh_24EB (cudy_router) | Reported | **19h**, 3m, 2m, 2m, 2m | - | - | not armed | - | - | - | clock | 48211 | - | - | - | - |
| Mesh_69F2 (cudy_router) | Reported | 2m, 3m, 3m, 3m, **3m** | - | - | not armed | - | - | - | clock | 26550 | - | - | - | - |
| MG MG4 ELECTRIC LSJWH4097RN105299 (mqtt) | Reported | 13h, 10h, 12h, **1 day**, 2m | - | - | not armed | - | - | - | clock | 3223 | - | - | - | 59.1% |
| Mikrowelle (mqtt) | Reported | 8m, 8m, 7m, **16m**, 7m | - | - | not armed | - | - | - | clock | 24483 | 120.1 125.53 120.31 127.39 **117.95** | 122.9 | 97.9 | - |
| Müllsteckdose (mqtt) | Reported | 53m, 4h, 3h, 2h, **4h** | - | - | not armed | - | - | - | clock | 2138 | **72.78** 88.86 101.05 74.87 73.56 | 81.9 | 36.9 | - |
| Nous Chair Sensor ZigBee (mqtt) | Reported | 4h, **8h**, 4h, 8h, 4h | - | - | not armed | - | - | - | clock | 124 | 114.93 **52.31** 113.38 118.72 132 | 116.0 | -6.6 | 87% |
| O2 Router (mqtt) | Reported | 32s, 30s, 30s, 30s, **37s** | - | - | not armed | - | - | - | clock | 57446 | 244 243.98 **243.97** 244 244 | 244.0 | 219.0 | - |
| Orangina (tuya_local) | Reported | 35s, 36s, 39s, 36s, **3m** | - | - | not armed | - | - | - | clock | 13709 | - | - | - | - |
| Plant Tent (mqtt) | Reported | 10m, **21m**, 20m, 13m, 10m | - | - | not armed | - | - | - | clock | 15183 | **84.22** 108.11 110.06 98.84 112.21 | 109.1 | 84.1 | - |
| Plant Tent Fan (mqtt) | Reported | 1h, 38m, **2h**, 31m, 47m | - | - | not armed | - | - | - | clock | 1627 | **79.37** 105.85 104.03 91.88 112.48 | 104.9 | 75.2 | - |
| Pool Pumpe (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pool Temperature ZigBee (mqtt) | Reported | 1h, 1h, 1h, 1h, **1h** | - | - | not armed | - | - | - | clock | 389 | 94.23 86.49 **84.5** 90.67 91.7 | 88.6 | 63.6 | 39% |
| Poolregenwasserpumpe (tuya_local) | Reported | 35s, 35s, 35s, 38s, **56s** | - | - | not armed | - | - | - | clock | 41652 | - | - | - | - |
| Rain Sun Flower (mqtt) | Reported | 2h, 3m, 3m, 14m, **5h** | - | - | not armed | - | - | - | clock | 16395 | **86.45** 114.14 112.86 100.1 119.25 | 113.5 | 85.3 | 90% |
| RaspberryPi (beszel_api) | Reported | 87s, 64s, 63s, **2m**, 74s | - | - | not armed | - | - | - | clock | 56656 | - | - | - | - |
| Regal_Planzen (mqtt) | Reported | 44m, 44m, 40m, **59m**, 40m | - | - | not armed | - | - | - | clock | 27036 | - | - | - | - |
| Regenwasserpumpe (tasmota) | Reported | 62s, **64s**, 62s, 63s, 62s | - | - | not armed | - | - | - | clock | 64640 | -66.12 -66.5 **-67.47** -63.14 -59.91 | -64.8 | -76.7 | - |
| Renault Zoe (renault) | Reported | 11m, 12m, 12m, 8m, **12m** | - | - | not armed | - | - | - | clock | 8035 | - | - | - | 87% |
| rp2040-paludarium (esphome) | Muted (UNAV) | 14h, 14h, 14h, **14h**, 2m | - | - | not armed | - | - | - | clock | 7059 | - | - | - | - |
| S3 Zero - Kallax Licht (esphome) | Reported | 2m, **3m**, 3m, 3m, 3m | - | - | not armed | - | - | - | clock | 3959 | - | - | - | - |
| s3-zero-lichtschranke (esphome) | Reported | 2m, **3m**, 3m, 3m, 2m | - | - | not armed | - | - | - | clock | 7549 | - | - | - | - |
| Sauger (tasmota) | Reported | 61s, 62s, 67s, **2m**, 62s | - | - | not armed | - | - | - | clock | 114696 | **-75.81** -69.97 -67.99 -71.81 -71.98 | -70.9 | -77.4 | - |
| scb (kostal_plenticore) | Reported | 17s, 15s, 15s, **19s**, 14s | - | - | not armed | - | - | - | clock | 594888 | - | - | - | - |
| Schlafzimmer Fenster (mqtt) | Reported | **9h**, 4h, 4h, 4h, 4h | - | - | not armed | - | - | - | clock | 139 | **79.77** 92 92.06 88.83 88.18 | 90.4 | 65.4 | 81% |
| Schreibtisch Links (mqtt) | Reported | 85s, 64s, 74s, **2m**, 2m | - | - | not armed | - | - | - | clock | 49563 | 80.87 **49.51** 50.7 58.97 54.83 | 52.8 | 27.8 | - |
| Schreibtisch Links Power Strip (mqtt) | Reported | 26m, 55m, 44m, 30m, **1h** | - | - | not armed | - | - | - | clock | 1558 | **46.55** 58.69 47.93 61.23 95.78 | 60.0 | -11.9 | - |
| Schreibtisch Rechts (mqtt) | Reported | 2m, 2m, 2m, **2m**, 2m | - | - | not armed | - | - | - | clock | 44803 | 79.18 61.26 40.48 **29.27** 40.01 | 40.2 | -6.1 | - |
| Schreibtisch Rechts Power Strip (mqtt) | Reported | 20m, 41m, 34m, 30m, **45m** | - | - | not armed | - | - | - | clock | 2083 | 24.79 **12.54** 14.09 34.35 37.29 | 24.2 | -21.0 | - |
| Server Plug (mqtt) | Reported | **40m**, 19m, 15m, 13m, 20m | - | - | not armed | - | - | - | clock | 7385 | 240 240 240 240 **240** | 240.0 | 215.0 | - |
| Shawn (sunseeker) | Reported | **16h**, 12h, 9h, 9h, 8h | - | - | not armed | - | - | - | clock | 765 | - | - | - | 92% |
| Smart Meter (mqtt) | Reported | 9s, 10s, 14s, **14s**, 11s | - | - | not armed | - | - | - | clock | 85033 | - | - | - | - |
| Smart Valve controller (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Solar Forecast Energy AI (solar_forecast_eai) | Reported | 32s, 31s, **32s**, 31s, 31s | - | - | not armed | - | - | - | clock | 777654 | - | - | - | - |
| Solar Forecast GPM (grid_price_monitor) | Reported | 5m, 5m, 5m, **5m**, 5m | - | - | not armed | - | - | - | clock | 18501 | - | - | - | - |
| Solar Forecast ML (solar_forecast_ml) | Reported | 32s, 32s, **32s**, 30s, 31s | - | - | not armed | - | - | - | clock | 221473 | - | - | - | - |
| Solar Forecast STATS (sfml_stats) | Reported | 16s, 18s, **20s**, 18s, 19s | - | - | not armed | - | - | - | clock | 94993 | - | - | - | - |
| Solar To Home Dynamic Energy Cost (dynamic_energy_cost) | Reported | 1h, **1h**, 1h, 1h, 1h | - | - | not armed | - | - | - | clock | 78811 | - | - | - | - |
| Soundmaster NR850 (infrared_remotes) | Muted (FRZ) | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Spülmaschine (ha_washdata) | Reported | 14s, 17s, 15s, 15s, **30s** | - | - | not armed | - | - | - | clock | 387054 | - | - | - | - |
| Spülmaschine (tasmota) | Reported | 13s, 17s, 14s, 15s, **3m** | - | - | not armed | - | - | - | clock | 227141 | -61 -61 -61 -61 **-61** | -61.0 | -67.0 | - |
| Stephans Iphone (icloud3) | Reported | 59m, **59m**, 54m, 58m, 53m | - | - | not armed | - | - | - | clock | 37825 | - | - | - | - |
| Strimmer (esphome) | Reported | 48m, **1h**, 41m, 43m, 32m | - | - | not armed | - | - | - | clock | 4249 | - | - | - | - |
| Sunlight Intensity (sunlight_intensity) | Reported | 9m, 6m, 6m, **10m**, 9m | - | - | not armed | - | - | - | clock | 5656 | - | - | - | - |
| T&H Bad ZigBee (mqtt) | Reported | **2h**, 1h, 1h, 1h, 1h | - | - | not armed | - | - | - | clock | 1569 | **84.4** 89.23 91.98 91.36 89.02 | 90.3 | 65.3 | 100% |
| T&H Duncan Zigbee (mqtt) | Reported | **1h**, 54m, 1h, 1h, 1h | - | - | not armed | - | - | - | clock | 746 | 96.89 **50.55** 67.18 103.36 55.51 | 61.3 | -21.3 | 100% |
| T&H Garage Gefrierschrank ZigBee (mqtt) | Reported | **15m**, 15m, 15m, 15m, 15m | - | - | not armed | - | - | - | clock | 1352 | - | - | - | 100% |
| T&H Garage ZigBee (mqtt) | Reported | 2h, 1h, 2h, **3h**, 1h | - | - | not armed | - | - | - | clock | 344 | 148.33 151.99 **130.05** 164.16 173.35 | 158.1 | 93.2 | 38% |
| T&H Gefrierschrank Keller ZigBee (mqtt) | Reported | 55m, 55m, **55m**, 55m, 55m | - | - | not armed | - | - | - | clock | 719 | 92.27 94.21 104.54 95.09 **82.13** | 94.7 | 62.8 | 100% |
| T&H Gästeklo Zigbee (mqtt) | Reported | 3h, 2h, 1h, **3h**, 2h | - | - | not armed | - | - | - | clock | 488 | 240 240 240 240 **240** | 240.0 | 215.0 | 100% |
| T&H Hobbyraum ZigBee (mqtt) | Reported | 57m, 1h, 2h, 1h, **5h** | - | - | not armed | - | - | - | clock | 450 | **70.92** 76.55 74.26 85.19 113.67 | 80.9 | 18.1 | 100% |
| T&H Kinderbad Zigbee (mqtt) | Reported | 1h, 1h, **1h**, 1h, 1h | - | - | not armed | - | - | - | clock | 874 | 59.15 51.25 64.79 **39.93** 69.32 | 58.0 | 11.8 | 100% |
| T&H Kostal Zigbee (mqtt) | Reported | **30m**, 30m, 30m, 30m, 30m | - | - | not armed | - | - | - | clock | 758 | 240 240 240 240 **240** | 240.0 | 215.0 | 100% |
| T&H Kühlschrank Draußen ZigBee (mqtt) | Reported | 39m, 24m, 38m, 35m, **43m** | - | - | not armed | - | - | - | clock | 874 | ~~**21.74**~~ 60.14 63.02 72 72.17 | 67.5 | 42.5 | 38.5% |
| T&H Kühlschrank Drinnen ZigBee (mqtt) | Reported | 43m, 45m, **47m**, 33m, 45m | - | - | not armed | - | - | - | clock | 788 | 47.92 **44.97** 48.07 49.86 51.94 | 49.0 | 24.0 | 87% |
| T&H Kühlschrank Keller ZigBee (mqtt) | Reported | 27m, **28m**, 27m, 18m, 28m | - | - | not armed | - | - | - | clock | 2128 | **71.26** 73.02 75.4 77.07 85.65 | 76.2 | 51.2 | 100% |
| T&H Terra LO (mqtt) | Reported | 30m, **38m**, 30m, 30m, 30m | - | - | not armed | - | - | - | clock | 1054 | **59.17** 60.27 88.77 92.95 125.66 | 90.9 | -1.9 | 100% |
| T&H Terra LU (mqtt) | Reported | 30m, 30m, 30m, 30m, **30m** | - | - | not armed | - | - | - | clock | 783 | **76.61** 84.94 88.01 82.9 120.08 | 86.5 | 25.8 | 100% |
| T&H Terra RO (mqtt) | Reported | 30m, 30m, 30m, 30m, **30m** | - | - | not armed | - | - | - | clock | 905 | 99.83 110.16 82.92 **77.78** 120.99 | 96.5 | 24.1 | 100% |
| T&H Terra RU (mqtt) | Reported | 30m, 30m, 30m, 30m, **30m** | - | - | not armed | - | - | - | clock | 804 | 91.45 66.43 **61.05** 103.69 128 | 85.1 | -24.9 | 100% |
| T&H Waschküche ZigBee (mqtt) | Reported | **1h**, 1h, 58m, 52m, 1h | - | - | not armed | - | - | - | clock | 771 | 29.16 37.08 29.28 16.88 **11.98** | 23.1 | -16.6 | 100% |
| T&H Weinkeller ZigBee (mqtt) | Reported | **3h**, 2h, 3h, 2h, 2h | - | - | not armed | - | - | - | clock | 279 | ~~**73.66**~~ 158.61 167.97 164.04 160.57 | 162.3 | 137.3 | 56% |
| Tavascan (tibber) | Reported | **3m**, 2m, 3m, 2m, 3m | - | - | not armed | - | - | - | clock | 35380 | - | - | - | 47% |
| Terrarium Controller (mqtt) | Reported | 27m, 36m, 28m, 30m, **40m** | - | - | not armed | - | - | - | clock | 2887 | **28.62** 34.24 41.6 39.15 34.91 | 37.0 | 12.0 | - |
| Terrasse Tapo (frigate) | Reported | 39s, 40s, 39s, **2h**, 16s | - | - | not armed | - | - | - | clock | 128498 | - | - | - | - |
| Tibber Pulse+Bridge (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Tibber Pulse+Bridge \[local push\] (tibber_local) | Muted (BAT) | 42s, 43s, 41s, **43s**, 42s | - | - | not armed | - | - | - | clock | 2515546 | - | - | - | **0%** |
| Treppe LED Lichterkette Zigbee (mqtt) | Reported | 11m, 17m, 15m, **18m**, 8m | - | - | not armed | - | - | - | clock | 9138 | 192.15 195.56 192.17 195.99 **192.01** | 193.9 | 168.9 | - |
| Treppenhaus (mqtt) | Reported | 2h, 2h, 55m, 55m, **2h** | - | - | not armed | - | - | - | clock | 7224 | **86.2** 88.84 91.7 88.11 88.2 | 88.5 | 63.5 | 100% |
| Trockner & Waschmaschine Button (mqtt) | Reported | 4h, **8h**, 8h, 8h, 4h | - | - | not armed | - | - | - | clock | 67 | ~~**100.61**~~ 158.98 167.99 164 164.05 | 164.0 | 139.0 | 100% |
| Trockner (ha_washdata) | Reported | 18s, 19s, 22s, **23s**, 18s | - | - | not armed | - | - | - | clock | 218244 | - | - | - | - |
| Trockner (tasmota) | Reported | 18s, 19s, 21s, **38s**, 18s | - | - | not armed | - | - | - | clock | 142617 | -57.89 -57.02 -57.45 **-57.98** -57.84 | -57.6 | -63.6 | - |
| Ugreen Nas (beszel_api) | Reported | 87s, 64s, 63s, **2m**, 74s | - | - | not armed | - | - | - | clock | 134558 | - | - | - | - |
| Ups0 (nut) | Reported | **19m**, 11m, 9m, 12m, 12m | - | - | not armed | - | - | - | clock | 33558 | - | - | - | 100% |
| US2000 (nut) | Reported | 48m, 55m, 48m, 48m, **56m** | - | - | not armed | - | - | - | clock | 1720 | - | - | - | 100% |
| Velux WLR 160 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Waschküche Fenster (mqtt) | Reported | 6h, **10h**, 6h, 4h, 4h | - | - | not armed | - | - | - | clock | 73 | **156.52** 161.15 168.02 164.04 160.1 | 162.6 | 137.6 | 100% |
| Waschmaschine (ha_washdata) | Reported | 17s, 21s, 20s, **23s**, 19s | - | - | not armed | - | - | - | clock | 306806 | - | - | - | - |
| Waschmaschine (tasmota) | Reported | 18s, 21s, 19s, **23s**, 21s | - | - | not armed | - | - | - | clock | 150845 | -58.98 -58.99 -58.94 -59 **-59** | -59.0 | -65.0 | - |
| Watermeter (homewizard) | Reported | 44s, **46s**, 43s, 41s, 44s | - | - | not armed | - | - | - | clock | 169772 | - | - | - | - |
| Weihnachtsbaum ZigBee (mqtt) | Reported | 11m, 15m, 14m, **17m**, 11m | - | - | not armed | - | - | - | clock | 26447 | 67.49 67.18 86.78 92.71 **66.28** | 77.0 | 30.2 | - |
| White IR Sender (mqtt) | Reported | 13h, 11h, 11h, **16h**, 8h | - | - | not armed | - | - | - | clock | 71 | 68 64.17 **52.01** 72 132 | 68.1 | -55.2 | 100% |
| Wintergarten Plant Light (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Wintergarten Tür (mqtt) | Reported | 2h, 2h, **4h**, 4h, 2h | - | - | not armed | - | - | - | clock | 349 | **45.03** 53.84 69.49 60.11 53.76 | 57.0 | 31.3 | 100% |
| Wohnzimmer (tuya) | Reported | **27m**, 20m, 21m, 18m, 18m | - | - | not armed | - | - | - | clock | 33903 | - | - | - | - |
| Wohnzimmer Pflanzenlampe (mqtt) | Reported | 17m, 15m, 20m, **33m**, 16m | - | - | not armed | - | - | - | clock | 4466 | **50.61** 62.41 60.63 56.61 64.12 | 61.5 | 36.5 | - |
| ZbDongel M21 Router Garage (mqtt) | Reported | 8h, 4h, **8h**, 6h, 4h | - | - | not armed | - | - | - | clock | 207 | 149.12 152 **131.32** 156.21 171.14 | 154.1 | 97.2 | - |
| ZbDongel M21 Router Gartenhaus (mqtt) | Reported | 1h, 1h, 1h, 1h, **3h** | - | - | not armed | - | - | - | clock | 431 | 95.35 86.43 **84.55** 88.78 93.96 | 87.6 | 62.6 | - |
| Zirkulationspumpe ZigBee (mqtt) | Reported | 11m, **19m**, 12m, 14m, 9m | - | - | not armed | - | - | - | clock | 7975 | 60.52 50.34 66.44 70.26 **48.55** | 58.4 | 20.1 | - |

201 watched devices.
