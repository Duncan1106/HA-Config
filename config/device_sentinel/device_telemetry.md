# Device Sentinel v0.31.12 Learned Statistics

Written 23 December 2026 at 16:54 (setup)

How to read this file: [The Diagnostic Reports](https://github.com/TheThinkingHome/device_sentinel/wiki/The-Diagnostic-Reports) on the Device Sentinel wiki.

All series read newest first. SIGNAL is each device's daily low, its time-weighted 5th percentile, over the last 30 days. A bad day, one whose low fell below that day's bad-day line, is ~~struck~~; the lowest day is **bold**; a rail-only day shows as a dash. ITS NORMAL and BAD-DAY LINE are today's, the figures the dashboard shows on the device's page: a link is weak on a day its low falls below the bad-day line. A warning sign at the front of the cell marks a device that spoke for three days and said nothing but the rail fill value: a stuck reading that shows as perfect signal and is the opposite, a near-certain fault worth a power cycle or a re-bind. BAT LEVEL is the daily battery level, with any reading at or below the low threshold **bold**. excl means signal-muted: still recorded, not judged.

STATUS is Reported (judged for everything) or Muted with the reason in parentheses: GLB global (all judgment off), BAT battery, SIG signal, FRZ freeze, UNAV unavailable. GLB shows alone; the section reasons combine, Muted (BAT, FRZ). A muted device keeps recording; muting suppresses judgment, not observation.

Rule: a device's freeze window is the shorter of two rhythms, plus the grace margin. TRIMMED is the **Trimmed Maximum**: of the last 14 days' longest gaps, the top 1 are ~~set aside~~ and the longest of the rest is the rhythm. k=1 once a device has 7 daily maxima; below that nothing is trimmed and the window basis is the plain maximum (too few samples to tell an outlier from the rhythm).

LOG-NORMAL is the **Log-Normal Percentile**: from a device's 28th day, over up to its last 42, it works on the logarithm of each day's longest gap, sets aside every day more than 2.5 spreads above or below the mean, again until none is, and takes the mean of the rest plus 1.2816 spreads, the 90th-percentile day; the spread never reads below 0.15. A firmware update, a battery change or a re-pair starts its days again. RULE IN USE names the shorter, with the days it read; WINDOW is the wait judgment uses. DAYS READ / SET ASIDE and TYPICAL / SPREAD are the Log-Normal Percentile's working: TYPICAL is the device's usual longest gap and SPREAD how far its days scatter around it, as a share.

Tunables: grace 300 s, storm 15 devices/2 s (exempt at 10/h), taint debounce 10 min + 10% of window, arming floor 7 days, judge on 14 days, keep 180 days.

## Devices With a Fault (23)

As of 23 December 2026 at 16:54. Every device with a fault, grouped by family. A duration is how long the fault had lasted when this was written. The tag is the problem list state: open, acknowledged (silenced from notifications, still shown here), or removed from the list by hand while the fault persists.

### Freeze

- **esp32 c3 mini - goe22-controll** (unavailable) for 7h [○ open]
- **GX53 B1** (never_reported) for 2 days 15h [○ open]
- **GX53 B2** (never_reported) for 2 days 15h [○ open]
- **GX53 C1** (never_reported) for 2 days 15h [○ open]
- **GX53 C2** (never_reported) for 2 days 15h [○ open]
- **GX53 G1** (unavailable) for 20h [○ open]
- **GX53 G2** (unavailable) for 20h [○ open]
- **GX53 G3** (unavailable) for 20h [○ open]
- **GX53 G4** (unavailable) for 20h [○ open]
- **GX53 G5** (unavailable) for 20h [○ open]
- **GX53 S1** (unavailable) for 20h [○ open]
- **GX53 S2** (unavailable) for 20h [○ open]
- **GX53 SM1** (never_reported) for 2 days 15h [○ open]
- **GX53 SM2** (never_reported) for 2 days 15h [○ open]
- **GX53 SO1** (never_reported) for 2 days 15h [○ open]
- **GX53 SO2** (never_reported) for 2 days 15h [○ open]
- **GX53 SO3** (never_reported) for 2 days 15h [○ open]
- **GX53 SO4** (never_reported) for 2 days 15h [○ open]
- **Pool Pumpe** (never_reported) for 2 days 15h [○ open]
- **Smart Valve controller** (never_reported) for 2 days 15h [○ open]
- **Tibber Pulse+Bridge** (never_reported) for 2 days 15h [○ open]
- **Velux WLR 160** (never_reported) for 2 days 15h [○ open]
- **Wintergarten Plant Light** (never_reported) for 2 days 15h [○ open]

## Learned Statistics

| DEVICE (INTEGRATION) | STATUS | GAPS (K=1) | TRIMMED | LOG-NORMAL | RULE IN USE | WINDOW | DAYS READ / SET ASIDE | TYPICAL / SPREAD | CLOCK | EVENTS | SIGNAL | ITS NORMAL | BAD-DAY LINE | BAT LEVEL (floors alkaline 10% / lithium 20% / rechargeable 20%) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| AC Din Rail Switch (tuya_local) | Reported | 36s, 39s, 41s, **47s** | - | - | not armed | - | - | - | clock | 25624 | - | - | - | - |
| Aeotec Repeater 2 (mqtt) | Reported | 58m, 2h, 1h, **4h** | - | - | not armed | - | - | - | clock | 689 | **97.02** 113.48 102.76 120.22 | - | - | - |
| Ankleidezimmer Pflanzenlampe (mqtt) | Reported | 17m, 14m, **20m**, 19m | - | - | not armed | - | - | - | clock | 9971 | 81.42 93.03 85.26 **44.47** | - | - | - |
| Aqara Vibration & Gilt Sensor (mqtt) | Reported | 1h, 1h, 2h, **2h** | - | - | not armed | - | - | - | clock | 817 | 72.67 36.58 **20.99** 40.53 | - | - | 50% |
| Autos Tapo (frigate) | Reported | **40s**, 39s, 34s, 11s | - | - | not armed | - | - | - | clock | 122790 | - | - | - | - |
| Backofen (tasmota) | Reported | 31s, 22s, 33s, **7m** | - | - | not armed | - | - | - | clock | 139682 | **-53.48** -46.55 -52.77 -48.97 | - | - | - |
| Bad (tuya) | Reported | **2h**, 23m, 49m, 53m | - | - | not armed | - | - | - | clock | 24720 | - | - | - | - |
| Bad Fenster (mqtt) | Reported | 7h, 7h, **12h**, 5h | - | - | not armed | - | - | - | clock | 103 | 38.3 44.23 62.97 **36.2** | - | - | 100% |
| Bad Nachtlicht (mqtt) | Reported | 1h, **2h**, 40m, 30m | - | - | not armed | - | - | - | clock | 4665 | 53.63 66.3 **45.38** 80.23 | - | - | - |
| Bad Spiegellicht (mqtt) | Reported | **50m**, 10m, 11m, 10m | - | - | not armed | - | - | - | clock | 7747 | 46.82 **43.93** 46.03 47.42 | - | - | - |
| Battery 1 (esphome) | Reported | 54s, 51s, **67s**, 50s | - | - | not armed | - | - | - | clock | 262792 | - | - | - | 67% |
| Battery 2 (esphome) | Reported | 72s, **74s**, 53s, 44s | - | - | not armed | - | - | - | clock | 256983 | - | - | - | 46% |
| Battery Charge From Solar Dynamic Energy Cost (dynamic_energy_cost) | Reported | **1h**, 1h, 1h, 1h | - | - | not armed | - | - | - | clock | 15670 | - | - | - | - |
| Bett Plug Left (mqtt) | Reported | 74s, **2m**, 2m, 86s | - | - | not armed | - | - | - | clock | 44186 | 123.22 110.22 **98.96** 117.88 | - | - | - |
| Bett Plug Right (mqtt) | Reported | 2m, **3m**, 89s, 2m | - | - | not armed | - | - | - | clock | 42453 | 114.5 108.12 **98.1** 116.94 | - | - | - |
| Bett Strip (mqtt) | Reported | 12m, 9m, 10m, **18m** | - | - | not armed | - | - | - | clock | 12499 | 118.26 90.16 **86.76** 119.53 | - | - | - |
| Birdseye (frigate) | Reported | 6m, 6m, 5m, **9m** | - | - | not armed | - | - | - | clock | 1331 | - | - | - | - |
| BKw (tasmota) | Reported | 41s, 53s, 53s, **71s** | - | - | not armed | - | - | - | clock | 95390 | **-63.77** -63.02 -62.98 -61.2 | - | - | - |
| Boiler (mqtt) | Reported | 45m, **57m**, 56m, 44m | - | - | not armed | - | - | - | clock | 2532 | 91.41 106.72 99.54 **89.04** | - | - | 91% |
| BookStack: Homeassistant Sync (bookstack_sync) | Reported | **2m** | - | - | not armed | - | - | - | clock | 938 | - | - | - | - |
| Button ZigBee (mqtt) | Reported | 2h, **5h**, 1h, 4h | - | - | not armed | - | - | - | clock | 126 | **57.49** 77.38 57.78 86.7 | - | - | 100% |
| CUPRA Tavascan (ELECTRIC_VEHICLES) (octopus_germany) | Reported | 5m, 4m, 5m, **5m** | - | - | not armed | - | - | - | clock | 4830 | - | - | - | 47% |
| Cupra Tavascan (vag_connect) | Reported | 14h, **20h**, 9h, 16h | - | - | not armed | - | - | - | seen | 2902 | - | - | - | 47% |
| D9 Max Gen 2 (dreame_vacuum) | Reported | 6m, **6m**, 5m, 5m | - | - | not armed | - | - | - | clock | 16340 | - | - | - | - |
| Dachfenster Wintergarten Links (mqtt) | Reported | 4h, 4h, 4h, **7h** | - | - | not armed | - | - | - | clock | 76 | **76.49** 86.48 117.1 112.28 | - | - | 100% |
| Dachfenster Wintergarten Rechts (mqtt) | Reported | 4h, 4h, 4h, **6h** | - | - | not armed | - | - | - | clock | 89 | 72.01 56.56 60.99 **44.68** | - | - | 100% |
| Desk Paludarium Links (mqtt) | Reported | 1h, 1h, 25m, **2h** | - | - | not armed | - | - | - | clock | 2239 | **40.01** 71.37 67.38 48.52 | - | - | - |
| Desk Paludarium Turm Links (mqtt) | Muted (UNAV) | 15m, **19m**, 15m, 17m | - | - | not armed | - | - | - | clock | 1198 | **24** 48.3 57.17 44.56 | - | - | - |
| Desk Paludarium Turm Rechts (mqtt) | Muted (UNAV) | 10m, **15m**, 15m, 11m | - | - | not armed | - | - | - | clock | 2011 | 78.02 **48.88** 77.46 76.92 | - | - | - |
| Ding Dong Tapo (frigate) | Reported | 40s, 39s, **2h**, 30s | - | - | not armed | - | - | - | clock | 121038 | - | - | - | - |
| Duncan (tuya) | Reported | 3h, **6h**, 5h, 3h | - | - | not armed | - | - | - | clock | 4697 | - | - | - | - |
| Duncan Fenster (mqtt) | Reported | 11h, 6h, **11h**, 8h | - | - | not armed | - | - | - | clock | 68 | 128.2 **44.72** 108 124 | - | - | 98% |
| Duncan Lichtschalter (mqtt) | Reported | **14m**, 7m, 7m, 11m | - | - | not armed | - | - | - | clock | 12752 | 101.79 **86.23** 97.28 119.08 | - | - | - |
| Dunstabzugshaube (mqtt) | Reported | 2m, 3m, **3m**, 2m | - | - | not armed | - | - | - | clock | 51092 | 62.14 62.59 62.55 **60.36** | - | - | - |
| EMQX Broker (mqtt) | Reported | 39s, 33s, **40s**, 37s | - | - | not armed | - | - | - | clock | 39955 | - | - | - | - |
| Enya Schreibtisch (mqtt) | Reported | 18m, **20m**, 8m, 17m | - | - | not armed | - | - | - | clock | 10525 | 121.57 111.05 **100.3** 119.92 | - | - | - |
| Enyas Iphone (icloud3) | Reported | **59m**, 52m, 59m, 59m | - | - | not armed | - | - | - | clock | 109133 | - | - | - | - |
| esp32 c3 mini - bett nachtlicht (esphome) | Reported | 2m, 2m, **3m**, 2m | - | - | not armed | - | - | - | clock | 13787 | - | - | - | - |
| esp32 c3 mini - goe22-controll (mqtt) | Reported | **3m** | - | - | not armed | - | - | - | clock | 1702 | - | - | - | - |
| esp32 c3 mini - large Paludarium (esphome) | Muted (UNAV) | 14h, 14h, **14h**, 30m | - | - | not armed | - | - | - | clock | 29425 | - | - | - | - |
| esp32 c3 mini - picture light (esphome) | Reported | **3m**, 3m, 3m, 3m | - | - | not armed | - | - | - | clock | 3557 | - | - | - | - |
| esp32 c3 mini - Treppenhaus (esphome) | Reported | 2m, 2m, 2m, **3m** | - | - | not armed | - | - | - | clock | 3664 | - | - | - | - |
| esp32 c3 zero - epever (esphome) | Reported | 68s, **2m**, 82s, 60s | - | - | not armed | - | - | - | clock | 30330 | - | - | - | - |
| esp32 c6 zero - paludarium (esphome) | Reported | **11m**, 2m, 3m, 3m | - | - | not armed | - | - | - | clock | 4535 | **-53.96** | - | - | - |
| esp32 s3 zero - deye8k (esphome) | Reported | 3m, 2m, 2m, **3m** | - | - | not armed | - | - | - | clock | 14164 | -71 **-71** -70.74 -70.98 | - | - | - |
| Esszimmer Licht (mqtt) | Reported | 1h, **2h**, 1h, 1h | - | - | not armed | - | - | - | clock | 1104 | **44.06** 45.7 47.63 52.11 | - | - | - |
| Esszimmer Tür (mqtt) | Reported | 4h, **4h**, 2h, 2h | - | - | not armed | - | - | - | clock | 763 | 64.06 66.27 **56.19** 69.95 | - | - | 75% |
| Everything Presence Lite f1c0d0 (esphome) | Reported | 2h, 2h, **4h**, 2h | - | - | not armed | - | - | - | clock | 19947 | - | - | - | - |
| EZ1-M (apsystems) | Reported | 19s, 23s, **24s**, 23s | - | - | not armed | - | - | - | clock | 468180 | - | - | - | - |
| Felicity LiFePO4 (esphome) | Reported | 2m, 2m, **2m**, 2m | - | - | not armed | - | - | - | clock | 86151 | - | - | - | 56.5% |
| Fenster Licht Hinten ZigBee (mqtt) | Reported | 15m, **23m**, 9m, 17m | - | - | not armed | - | - | - | clock | 10470 | 122.7 108.58 **96.96** 115.58 | - | - | - |
| Fenster Licht Keller (mqtt) | Reported | 10m, 19m, 21m, **26m** | - | - | not armed | - | - | - | clock | 3991 | 75.21 **72.73** 72.92 84.6 | - | - | - |
| Fenster Licht Vorne ZigBee (mqtt) | Reported | 2m, 2m, **2m**, 2m | - | - | not armed | - | - | - | clock | 42472 | 64.1 64.7 **60.77** 62.99 | - | - | - |
| Fernseher (mqtt) | Reported | 5m, 3m, 5m, **13m** | - | - | not armed | - | - | - | clock | 16562 | 55.99 69.79 64.9 **45.19** | - | - | - |
| Frigate (frigate) | Reported | 48s, **48s**, 48s, 11s | - | - | not armed | - | - | - | clock | 548352 | - | - | - | - |
| Gang Bewegung (mqtt) | Reported | 1h, **2h**, 2h, 47m | - | - | not armed | - | - | - | clock | 8509 | 156.13 152.1 **144.14** 151.2 | - | - | 50% |
| Gang Bewegung Keller Tür (mqtt) | Reported | 3h, 4h, 3h, **4h** | - | - | not armed | - | - | - | clock | 2452 | **160.12** 168 164.12 162.75 | - | - | 100% |
| Ganglicht ZigBee LED (mqtt) | Reported | 2h, 2h, **3h**, 2h | - | - | not armed | - | - | - | clock | 1146 | 135.99 134.73 140.01 **132.09** | - | - | - |
| Gangsteckdose (mqtt) | Reported | 19m, 20m, **21m**, 19m | - | - | not armed | - | - | - | clock | 1369 | 152.55 152.72 143.58 **114.96** | - | - | - |
| Garage Door Controller (esphome) | Reported | **3m**, 3m, 3m, 3m | - | - | not armed | - | - | - | clock | 3568 | - | - | - | - |
| Garagedoor ZigBee (mqtt) | Reported | 5h, 4h, **5h**, 4h | - | - | not armed | - | - | - | clock | 289 | 151.99 **128.81** 151.11 175.12 | - | - | 60.5% |
| Garagentor (tasmota) | Reported | 2m, **2m**, 67s, 61s | - | - | not armed | - | - | - | clock | 27778 | -71.46 **-74.94** -73 -73.02 | - | - | - |
| Gartenhaus Technik (mqtt) | Reported | 30m, 30m, 30m, **45m** | - | - | not armed | - | - | - | clock | 1929 | 47.66 **29.43** 61.93 105.68 | - | - | - |
| Gartenhaus USB Switch Zigbee (mqtt) | Reported | 27m, 27m, 34m, **3h** | - | - | not armed | - | - | - | clock | 1508 | **77.94** 84.52 88.87 87.54 | - | - | - |
| Gefrierschrank (tasmota) | Reported | 63s, **64s**, 63s, 63s | - | - | not armed | - | - | - | clock | 36560 | **-62.91** -62.01 -62.74 -62.48 | - | - | - |
| go-eCharger 252682 (goecharger_mqtt) | Reported | 8s, 9s, 8s, **10s** | - | - | not armed | - | - | - | clock | 11521948 | **-66.41** -65.05 -65.96 -64.96 | - | - | - |
| go-eCharger 270862 (goecharger_mqtt) | Reported | 8s, 8s, 8s, **17s** | - | - | not armed | - | - | - | clock | 11804672 | **-75.24** -74.41 -73.88 -74.53 | - | - | - |
| GW1100A (ecowitt) | Reported | 67s, 63s, 67s, **2m** | - | - | not armed | - | - | - | clock | 141616 | - | - | - | - |
| GX53 B1 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 B2 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 C1 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 C2 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 G1 (tuya) | Reported | **9m** | - | - | not armed | - | - | - | clock | 18 | - | - | - | - |
| GX53 G2 (tuya) | Reported | **9m** | - | - | not armed | - | - | - | clock | 18 | - | - | - | - |
| GX53 G3 (tuya) | Reported | **9m** | - | - | not armed | - | - | - | clock | 18 | - | - | - | - |
| GX53 G4 (tuya) | Reported | **9m** | - | - | not armed | - | - | - | clock | 18 | - | - | - | - |
| GX53 G5 (tuya) | Reported | **9m** | - | - | not armed | - | - | - | clock | 18 | - | - | - | - |
| GX53 S1 (tuya) | Reported | **9m** | - | - | not armed | - | - | - | clock | 18 | - | - | - | - |
| GX53 S2 (tuya) | Reported | **9m** | - | - | not armed | - | - | - | clock | 18 | - | - | - | - |
| GX53 SM1 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 SM2 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 SO1 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 SO2 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 SO3 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GX53 SO4 (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Gästeklo Fenster (mqtt) | Reported | 6h, 5h, **6h**, 5h | - | - | not armed | - | - | - | clock | 115 | 152.07 156 152.21 **148.42** | - | - | 100% |
| HA Percyta (ha_percyta) | Reported | **57s**, 47s, 34s, 34s | - | - | not armed | - | - | - | clock | 13746 | - | - | - | - |
| Heizraum Lüfter Abluft (mqtt) | Reported | 9m, 9m, 9m, **14m** | - | - | not armed | - | - | - | clock | 9965 | 92.03 107.19 97.26 **88.89** | - | - | - |
| Heizraum Lüfter Zuluft (mqtt) | Reported | **9m**, 6m, 7m, 7m | - | - | not armed | - | - | - | clock | 12776 | 50.18 **50.03** 50.95 52.92 | - | - | - |
| Heizraum Wasser Sensor ZigBee (mqtt) | Reported | 4h, **12h**, 8h, 2h | - | - | not armed | - | - | - | clock | 59 | **85.3** 105.08 98.18 92.29 | - | - | 100% |
| Heizung (mqtt) | Reported | 11m, 12m, **19m**, 10m | - | - | not armed | - | - | - | clock | 20758 | **158.36** 166.05 162.97 160.11 | - | - | - |
| Heizungsverteiler EG (mqtt) | Reported | 47s, **47s**, 33s, 31s | - | - | not armed | - | - | - | clock | 48004 | **97.12** 115.95 106.74 114.24 | - | - | - |
| Heizungsverteiler OG (mqtt) | Reported | **2h**, 1h, 1h, 51m | - | - | not armed | - | - | - | clock | 1968 | 88.84 **88.22** 88.56 88.6 | - | - | - |
| Herd CT Klemme Zigbee (mqtt) | Reported | 62s, 69s, **73s**, 65s | - | - | not armed | - | - | - | clock | 48047 | 30.51 **20.79** 31.09 23.38 | - | - | - |
| Hobbyraum kleines Fenster (mqtt) | Reported | 9h, 9h, **12h**, 7h | - | - | not armed | - | - | - | clock | 32 | **113.38** 120.8 128 128 | - | - | 100% |
| Hobbyraum Technik (mqtt) | Reported | 21m, **45m**, 18m, 22m | - | - | not armed | - | - | - | clock | 4527 | 105.58 108.71 **95.5** 112.07 | - | - | - |
| HomeAssistant (beszel_api) | Reported | 64s, 63s, **2m**, 74s | - | - | not armed | - | - | - | clock | 66570 | - | - | - | - |
| iCloud3 Integration (icloud3) | Reported | 45m, **45m**, 44m, 44m | - | - | not armed | - | - | - | clock | 90221 | - | - | - | - |
| Internet & Server (tasmota) | Reported | 63s, 62s, **4m**, 62s | - | - | not armed | - | - | - | clock | 32779 | -60.33 -60.02 **-61.56** -61 | - | - | - |
| Inverter (solarman) | Reported | 28s, 35s, **40s**, 35s | - | - | not armed | - | - | - | clock | 7831528 | - | - | - | 67% |
| Kaffeemaschine Philips (tasmota) | Reported | 64s, **66s**, 65s, 61s | - | - | not armed | - | - | - | clock | 37074 | -50.93 -51.71 -52.79 **-80.37** | - | - | - |
| Kaffeemaschine Solis (tasmota) | Reported | 62s, 62s, **62s**, 62s | - | - | not armed | - | - | - | clock | 40972 | -57.97 -58.77 -57.62 **-60.09** | - | - | - |
| Kallax Plant Light Zigbee (mqtt) | Reported | **47m**, 28m, 23m, 37m | - | - | not armed | - | - | - | clock | 1745 | **56** 57.06 82.32 114.89 | - | - | - |
| Keller Tapo (frigate) | Reported | **40s**, 39s, 34s, 30s | - | - | not armed | - | - | - | clock | 120254 | - | - | - | - |
| Kinderbad (tuya) | Reported | **1h**, 52m, 56m, 55m | - | - | not armed | - | - | - | clock | 22060 | - | - | - | - |
| Kinderbad Fenster (mqtt) | Reported | **4h**, 4h, 3h, 2h | - | - | not armed | - | - | - | clock | 151 | 49.57 65.04 47.3 **10.03** | - | - | 100% |
| Küche (tuya) | Reported | 15m, **22m**, 17m, 16m | - | - | not armed | - | - | - | clock | 30920 | - | - | - | - |
| Küche Wasser Sensor ZigBee (mqtt) | Reported | 3h, 6h, **6h**, 2h | - | - | not armed | - | - | - | clock | 75 | 64.02 65.54 60.57 **60.19** | - | - | 100% |
| Kühlschrank Draußen (tasmota) | Reported | 63s, 66s, **2m**, 63s | - | - | not armed | - | - | - | clock | 36396 | **-68.18** -68.13 -67.88 -67.94 | - | - | - |
| Kühlschrank Drinnen (tasmota) | Reported | 4m, 4m, 4m, **5m** | - | - | not armed | - | - | - | clock | 45364 | -73.87 -77.11 -77.72 **-82.22** | - | - | - |
| L10s Ultra Gen 3 (dreame_vacuum) | Reported | 6m, 6m, 5m, **9m** | - | - | not armed | - | - | - | clock | 37466 | - | - | - | - |
| LED Strip Local (tuya_local) | Reported | 35s, 37s, 36s, **45s** | - | - | not armed | - | - | - | clock | 12707 | - | - | - | - |
| LENOVO Lenovo TB-J606F (esphome) | Reported | 2m, 2m, **3m**, 2m | - | - | not armed | - | - | - | clock | 22552 | - | - | - | 44% |
| Mesh_24EB (cudy_router) | Reported | **3m**, 2m, 2m, 2m | - | - | not armed | - | - | - | clock | 44468 | - | - | - | - |
| Mesh_69F2 (cudy_router) | Reported | 3m, 3m, 3m, **3m** | - | - | not armed | - | - | - | clock | 24958 | - | - | - | - |
| MG MG4 ELECTRIC LSJWH4097RN105299 (mqtt) | Reported | 10h, 12h, **1 day**, 2m | - | - | not armed | - | - | - | clock | 3223 | - | - | - | 59.1% |
| Mikrowelle (mqtt) | Reported | 8m, 7m, **16m**, 7m | - | - | not armed | - | - | - | clock | 22544 | 125.53 120.31 127.39 **117.95** | - | - | - |
| Müllsteckdose (mqtt) | Reported | 4h, 3h, 2h, **4h** | - | - | not armed | - | - | - | clock | 1915 | 88.86 101.05 74.87 **73.56** | - | - | - |
| Nous Chair Sensor ZigBee (mqtt) | Reported | **8h**, 4h, 8h, 4h | - | - | not armed | - | - | - | clock | 78 | **52.31** 113.38 118.72 132 | - | - | 87% |
| O2 Router (mqtt) | Reported | 30s, 30s, 30s, **37s** | - | - | not armed | - | - | - | clock | 54345 | 243.98 **243.97** 244 244 | - | - | - |
| Orangina (tuya_local) | Reported | 36s, 39s, 36s, **3m** | - | - | not armed | - | - | - | clock | 12892 | - | - | - | - |
| Plant Tent (mqtt) | Reported | **21m**, 20m, 13m, 10m | - | - | not armed | - | - | - | clock | 14198 | 108.11 110.06 **98.84** 112.21 | - | - | - |
| Plant Tent Fan (mqtt) | Reported | 38m, **2h**, 31m, 47m | - | - | not armed | - | - | - | clock | 1500 | 105.85 104.03 **91.88** 112.48 | - | - | - |
| Pool Pumpe (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pool Temperature ZigBee (mqtt) | Reported | 1h, 1h, 1h, **1h** | - | - | not armed | - | - | - | clock | 366 | 86.49 **84.5** 90.67 91.7 | - | - | 39% |
| Poolregenwasserpumpe (tuya_local) | Reported | 35s, 35s, 38s, **56s** | - | - | not armed | - | - | - | clock | 39153 | - | - | - | - |
| Rain Sun Flower (mqtt) | Reported | 3m, 3m, 14m, **5h** | - | - | not armed | - | - | - | clock | 16390 | 114.14 112.86 **100.1** 119.25 | - | - | 90% |
| RaspberryPi (beszel_api) | Reported | 64s, 63s, **2m**, 74s | - | - | not armed | - | - | - | clock | 53256 | - | - | - | - |
| Regal_Planzen (mqtt) | Reported | 44m, 40m, **59m**, 40m | - | - | not armed | - | - | - | clock | 26123 | - | - | - | - |
| Regenwasserpumpe (tasmota) | Reported | **64s**, 62s, 63s, 62s | - | - | not armed | - | - | - | clock | 60982 | -66.5 **-67.47** -63.14 -59.91 | - | - | - |
| Renault Zoe (renault) | Reported | 12m, 12m, 8m, **12m** | - | - | not armed | - | - | - | clock | 7552 | - | - | - | 87% |
| rp2040-paludarium (esphome) | Muted (UNAV) | 14h, 14h, **14h**, 2m | - | - | not armed | - | - | - | clock | 6911 | - | - | - | - |
| S3 Zero - Kallax Licht (esphome) | Reported | **3m**, 3m, 3m, 3m | - | - | not armed | - | - | - | clock | 3649 | - | - | - | - |
| s3-zero-lichtschranke (esphome) | Reported | **3m**, 3m, 3m, 2m | - | - | not armed | - | - | - | clock | 6737 | - | - | - | - |
| Sauger (tasmota) | Reported | 62s, 67s, **2m**, 62s | - | - | not armed | - | - | - | clock | 110578 | -69.97 -67.99 -71.81 **-71.98** | - | - | - |
| scb (kostal_plenticore) | Reported | 15s, 15s, **19s**, 14s | - | - | not armed | - | - | - | clock | 559146 | - | - | - | - |
| Schlafzimmer Fenster (mqtt) | Reported | 4h, 4h, **4h**, 4h | - | - | not armed | - | - | - | clock | 133 | 92 92.06 88.83 **88.18** | - | - | 81% |
| Schreibtisch Links (mqtt) | Reported | 64s, 74s, **2m**, 2m | - | - | not armed | - | - | - | clock | 46455 | **49.51** 50.7 58.97 54.83 | - | - | - |
| Schreibtisch Links Power Strip (mqtt) | Reported | 55m, 44m, 30m, **1h** | - | - | not armed | - | - | - | clock | 1416 | 58.69 **47.93** 61.23 95.78 | - | - | - |
| Schreibtisch Rechts (mqtt) | Reported | 2m, 2m, **2m**, 2m | - | - | not armed | - | - | - | clock | 41621 | 61.26 40.48 **29.27** 40.01 | - | - | - |
| Schreibtisch Rechts Power Strip (mqtt) | Reported | 41m, 34m, 30m, **45m** | - | - | not armed | - | - | - | clock | 1879 | **12.54** 14.09 34.35 37.29 | - | - | - |
| Server Plug (mqtt) | Reported | 19m, 15m, 13m, **20m** | - | - | not armed | - | - | - | clock | 6794 | 240 240 240 **240** | - | - | - |
| Shawn (sunseeker) | Reported | **12h**, 9h, 9h, 8h | - | - | not armed | - | - | - | clock | 705 | - | - | - | 92% |
| Smart Meter (mqtt) | Reported | 10s, 14s, **14s**, 11s | - | - | not armed | - | - | - | clock | 79923 | - | - | - | - |
| Smart Valve controller (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Solar Forecast Energy AI (solar_forecast_eai) | Reported | 31s, **32s**, 31s, 31s | - | - | not armed | - | - | - | clock | 730026 | - | - | - | - |
| Solar Forecast GPM (grid_price_monitor) | Reported | 5m, 5m, **5m**, 5m | - | - | not armed | - | - | - | clock | 17383 | - | - | - | - |
| Solar Forecast ML (solar_forecast_ml) | Reported | 32s, **32s**, 30s, 31s | - | - | not armed | - | - | - | clock | 214437 | - | - | - | - |
| Solar Forecast STATS (sfml_stats) | Reported | 18s, **20s**, 18s, 19s | - | - | not armed | - | - | - | clock | 89280 | - | - | - | - |
| Solar To Home Dynamic Energy Cost (dynamic_energy_cost) | Reported | **1h**, 1h, 1h, 1h | - | - | not armed | - | - | - | clock | 78793 | - | - | - | - |
| Soundmaster NR850 (infrared_remotes) | Muted (FRZ) | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Spülmaschine (ha_washdata) | Reported | 17s, 15s, 15s, **30s** | - | - | not armed | - | - | - | clock | 349829 | - | - | - | - |
| Spülmaschine (tasmota) | Reported | 17s, 14s, 15s, **3m** | - | - | not armed | - | - | - | clock | 207486 | -61 -61 -61 **-61** | - | - | - |
| Stephans Iphone (icloud3) | Reported | **59m**, 54m, 58m, 53m | - | - | not armed | - | - | - | clock | 35299 | - | - | - | - |
| Strimmer (esphome) | Reported | **1h**, 41m, 43m, 32m | - | - | not armed | - | - | - | clock | 3861 | - | - | - | - |
| Sunlight Intensity (sunlight_intensity) | Reported | 6m, 6m, **10m**, 9m | - | - | not armed | - | - | - | clock | 5316 | - | - | - | - |
| T&H Bad ZigBee (mqtt) | Reported | **1h**, 1h, 1h, 1h | - | - | not armed | - | - | - | clock | 1476 | 89.23 91.98 91.36 **89.02** | - | - | 100% |
| T&H Duncan Zigbee (mqtt) | Reported | 54m, 1h, **1h**, 1h | - | - | not armed | - | - | - | clock | 709 | **50.55** 67.18 103.36 55.51 | - | - | 100% |
| T&H Garage Gefrierschrank ZigBee (mqtt) | Reported | 15m, **15m**, 15m, 15m | - | - | not armed | - | - | - | clock | 1267 | - | - | - | 100% |
| T&H Garage ZigBee (mqtt) | Reported | 1h, 2h, **3h**, 1h | - | - | not armed | - | - | - | clock | 324 | 151.99 **130.05** 164.16 173.35 | - | - | 38% |
| T&H Gefrierschrank Keller ZigBee (mqtt) | Reported | 55m, **55m**, 55m, 55m | - | - | not armed | - | - | - | clock | 670 | 94.21 104.54 95.09 **82.13** | - | - | 100% |
| T&H Gästeklo Zigbee (mqtt) | Reported | 2h, 1h, **3h**, 2h | - | - | not armed | - | - | - | clock | 474 | 240 240 240 **240** | - | - | 100% |
| T&H Hobbyraum ZigBee (mqtt) | Reported | 1h, 2h, 1h, **5h** | - | - | not armed | - | - | - | clock | 419 | 76.55 **74.26** 85.19 113.67 | - | - | 100% |
| T&H Kinderbad Zigbee (mqtt) | Reported | 1h, **1h**, 1h, 1h | - | - | not armed | - | - | - | clock | 829 | 51.25 64.79 **39.93** 69.32 | - | - | 100% |
| T&H Kostal Zigbee (mqtt) | Reported | 30m, **30m**, 30m, 30m | - | - | not armed | - | - | - | clock | 715 | 240 240 240 **240** | - | - | 100% |
| T&H Kühlschrank Draußen ZigBee (mqtt) | Reported | 24m, 38m, 35m, **43m** | - | - | not armed | - | - | - | clock | 810 | **60.14** 63.02 72 72.17 | - | - | 44% |
| T&H Kühlschrank Drinnen ZigBee (mqtt) | Reported | 45m, **47m**, 33m, 45m | - | - | not armed | - | - | - | clock | 730 | **44.97** 48.07 49.86 51.94 | - | - | 87% |
| T&H Kühlschrank Keller ZigBee (mqtt) | Reported | **28m**, 27m, 18m, 28m | - | - | not armed | - | - | - | clock | 1973 | **73.02** 75.4 77.07 85.65 | - | - | 100% |
| T&H Terra LO (mqtt) | Reported | **38m**, 30m, 30m, 30m | - | - | not armed | - | - | - | clock | 1002 | **60.27** 88.77 92.95 125.66 | - | - | 100% |
| T&H Terra LU (mqtt) | Reported | 30m, 30m, 30m, **30m** | - | - | not armed | - | - | - | clock | 730 | 84.94 88.01 **82.9** 120.08 | - | - | 100% |
| T&H Terra RO (mqtt) | Reported | 30m, 30m, 30m, **30m** | - | - | not armed | - | - | - | clock | 852 | 110.16 82.92 **77.78** 120.99 | - | - | 100% |
| T&H Terra RU (mqtt) | Reported | 30m, 30m, 30m, **30m** | - | - | not armed | - | - | - | clock | 755 | 66.43 **61.05** 103.69 128 | - | - | 100% |
| T&H Waschküche ZigBee (mqtt) | Reported | **1h**, 58m, 52m, 1h | - | - | not armed | - | - | - | clock | 720 | 37.08 29.28 16.88 **11.98** | - | - | 100% |
| T&H Weinkeller ZigBee (mqtt) | Reported | 2h, **3h**, 2h, 2h | - | - | not armed | - | - | - | clock | 256 | **158.61** 167.97 164.04 160.57 | - | - | 56% |
| Tavascan (tibber) | Reported | 2m, **3m**, 2m, 3m | - | - | not armed | - | - | - | clock | 33255 | - | - | - | 47% |
| Terrarium Controller (mqtt) | Reported | 36m, 28m, 30m, **40m** | - | - | not armed | - | - | - | clock | 2699 | **34.24** 41.6 39.15 34.91 | - | - | - |
| Terrasse Tapo (frigate) | Reported | 40s, 39s, **2h**, 16s | - | - | not armed | - | - | - | clock | 120568 | - | - | - | - |
| Tibber Pulse+Bridge (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Tibber Pulse+Bridge \[local push\] (tibber_local) | Muted (BAT) | 43s, 41s, **43s**, 42s | - | - | not armed | - | - | - | clock | 2364022 | - | - | - | **0%** |
| Treppe LED Lichterkette Zigbee (mqtt) | Reported | 17m, 15m, **18m**, 8m | - | - | not armed | - | - | - | clock | 8774 | 195.56 192.17 195.99 **192.01** | - | - | - |
| Treppenhaus (mqtt) | Reported | 2h, 55m, 55m, **2h** | - | - | not armed | - | - | - | clock | 6635 | 88.84 91.7 **88.11** 88.2 | - | - | 100% |
| Trockner & Waschmaschine Button (mqtt) | Reported | **8h**, 8h, 8h, 4h | - | - | not armed | - | - | - | clock | 60 | **158.98** 167.99 164 164.05 | - | - | 100% |
| Trockner (ha_washdata) | Reported | 19s, 22s, **23s**, 18s | - | - | not armed | - | - | - | clock | 205444 | - | - | - | - |
| Trockner (tasmota) | Reported | 19s, 21s, **38s**, 18s | - | - | not armed | - | - | - | clock | 134095 | -57.02 -57.45 **-57.98** -57.84 | - | - | - |
| Ugreen Nas (beszel_api) | Reported | 64s, 63s, **2m**, 74s | - | - | not armed | - | - | - | clock | 126483 | - | - | - | - |
| Ups0 (nut) | Reported | 11m, 9m, 12m, **12m** | - | - | not armed | - | - | - | clock | 31003 | - | - | - | 100% |
| US2000 (nut) | Reported | 55m, 48m, 48m, **56m** | - | - | not armed | - | - | - | clock | 1672 | - | - | - | 100% |
| Velux WLR 160 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Waschküche Fenster (mqtt) | Reported | **10h**, 6h, 4h, 4h | - | - | not armed | - | - | - | clock | 68 | 161.15 168.02 164.04 **160.1** | - | - | 100% |
| Waschmaschine (ha_washdata) | Reported | 21s, 20s, **23s**, 19s | - | - | not armed | - | - | - | clock | 292242 | - | - | - | - |
| Waschmaschine (tasmota) | Reported | 21s, 19s, **23s**, 21s | - | - | not armed | - | - | - | clock | 142323 | -58.99 -58.94 -59 **-59** | - | - | - |
| Watermeter (homewizard) | Reported | **46s**, 43s, 41s, 44s | - | - | not armed | - | - | - | clock | 159558 | - | - | - | - |
| Weihnachtsbaum ZigBee (mqtt) | Reported | 15m, 14m, **17m**, 11m | - | - | not armed | - | - | - | clock | 25418 | 67.18 86.78 92.71 **66.28** | - | - | - |
| White IR Sender (mqtt) | Reported | 11h, 11h, **16h**, 8h | - | - | not armed | - | - | - | clock | 69 | 64.17 **52.01** 72 132 | - | - | 100% |
| Wintergarten Plant Light (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Wintergarten Tür (mqtt) | Reported | 2h, **4h**, 4h, 2h | - | - | not armed | - | - | - | clock | 332 | 53.84 69.49 60.11 **53.76** | - | - | 100% |
| Wohnzimmer (tuya) | Reported | 20m, **21m**, 18m, 18m | - | - | not armed | - | - | - | clock | 32400 | - | - | - | - |
| Wohnzimmer Pflanzenlampe (mqtt) | Reported | 15m, 20m, **33m**, 16m | - | - | not armed | - | - | - | clock | 4151 | 62.41 60.63 **56.61** 64.12 | - | - | - |
| ZbDongel M21 Router Garage (mqtt) | Reported | 4h, **8h**, 6h, 4h | - | - | not armed | - | - | - | clock | 195 | 152 **131.32** 156.21 171.14 | - | - | - |
| ZbDongel M21 Router Gartenhaus (mqtt) | Reported | 1h, 1h, 1h, **3h** | - | - | not armed | - | - | - | clock | 399 | 86.43 **84.55** 88.78 93.96 | - | - | - |
| Zirkulationspumpe ZigBee (mqtt) | Reported | **19m**, 12m, 14m, 9m | - | - | not armed | - | - | - | clock | 7454 | 50.34 66.44 70.26 **48.55** | - | - | - |

201 watched devices.
