# Device Sentinel v0.31.12 Learned Statistics

Written 20 December 2026 at 08:00 (daily brief)

How to read this file: [The Diagnostic Reports](https://github.com/TheThinkingHome/device_sentinel/wiki/The-Diagnostic-Reports) on the Device Sentinel wiki.

All series read newest first. SIGNAL is each device's daily low, its time-weighted 5th percentile, over the last 30 days. A bad day, one whose low fell below that day's bad-day line, is ~~struck~~; the lowest day is **bold**; a rail-only day shows as a dash. ITS NORMAL and BAD-DAY LINE are today's, the figures the dashboard shows on the device's page: a link is weak on a day its low falls below the bad-day line. A warning sign at the front of the cell marks a device that spoke for three days and said nothing but the rail fill value: a stuck reading that shows as perfect signal and is the opposite, a near-certain fault worth a power cycle or a re-bind. BAT LEVEL is the daily battery level, with any reading at or below the low threshold **bold**. excl means signal-muted: still recorded, not judged.

STATUS is Reported (judged for everything) or Muted with the reason in parentheses: GLB global (all judgment off), BAT battery, SIG signal, FRZ freeze, UNAV unavailable. GLB shows alone; the section reasons combine, Muted (BAT, FRZ). A muted device keeps recording; muting suppresses judgment, not observation.

Rule: a device's freeze window is the shorter of two rhythms, plus the grace margin. TRIMMED is the **Trimmed Maximum**: of the last 14 days' longest gaps, the top 1 are ~~set aside~~ and the longest of the rest is the rhythm. k=1 once a device has 7 daily maxima; below that nothing is trimmed and the window basis is the plain maximum (too few samples to tell an outlier from the rhythm).

LOG-NORMAL is the **Log-Normal Percentile**: from a device's 28th day, over up to its last 42, it works on the logarithm of each day's longest gap, sets aside every day more than 2.5 spreads above or below the mean, again until none is, and takes the mean of the rest plus 1.2816 spreads, the 90th-percentile day; the spread never reads below 0.15. A firmware update, a battery change or a re-pair starts its days again. RULE IN USE names the shorter, with the days it read; WINDOW is the wait judgment uses. DAYS READ / SET ASIDE and TYPICAL / SPREAD are the Log-Normal Percentile's working: TYPICAL is the device's usual longest gap and SPREAD how far its days scatter around it, as a share.

From Dec 19 08:51: 0 device(s) waited on the Trimmed Maximum and 0 on the Log-Normal Percentile at the fold; 0 frozen listing(s) were made under the Log-Normal Percentile, 0 of them by a device that spoke again before the Trimmed Maximum would have listed it.

Tunables: grace 300 s, storm 15 devices/2 s (exempt at 10/h), taint debounce 10 min + 10% of window, arming floor 7 days, judge on 14 days, keep 180 days.

## Devices With a Fault (0)

As of 20 December 2026 at 08:00, nothing is frozen, unavailable, unknown, having short drop-outs, low on battery, or railed.

## Learned Statistics

| DEVICE (INTEGRATION) | STATUS | GAPS (K=1) | TRIMMED | LOG-NORMAL | RULE IN USE | WINDOW | DAYS READ / SET ASIDE | TYPICAL / SPREAD | CLOCK | EVENTS | SIGNAL | ITS NORMAL | BAD-DAY LINE | BAT LEVEL (floors alkaline 10% / lithium 20% / rechargeable 20%) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| AC Din Rail Switch (tuya_local) | Reported | **47s** | - | - | not armed | - | - | - | clock | 6980 | - | - | - | - |
| Aeotec Repeater 2 (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 186 | **120.22** | - | - | - |
| Alii Fig (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Alocasia boyceana (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Alocasia Dragons Breath (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Alocasia scalprum (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Aloe Vera (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Aloe Vera (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Amazonian Zebra Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Angel wings (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Angel wings (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Ankleidezimmer Pflanzenlampe (mqtt) | Reported | **17m** | - | - | not armed | - | - | - | clock | 2504 | **107.01** | - | - | - |
| Aqara Vibration & Gilt Sensor (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 215 | **40.53** | - | - | 50% |
| Arrowhead plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Arrowhead plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Autos Tapo (frigate) | Reported | **11s** | - | - | not armed | - | - | - | clock | 33994 | - | - | - | - |
| Backofen (tasmota) | Reported | **7m** | - | - | not armed | - | - | - | clock | 42280 | **-48.97** | - | - | - |
| Bad (tuya) | Reported | **53m** | - | - | not armed | - | - | - | clock | 5402 | - | - | - | - |
| Bad Fenster (mqtt) | Reported | **5h** | - | - | not armed | - | - | - | clock | 15 | **36.2** | - | - | 100% |
| Bad Nachtlicht (mqtt) | Reported | **30m** | - | - | not armed | - | - | - | clock | 952 | **80.23** | - | - | - |
| Bad Spiegellicht (mqtt) | Reported | **10m** | - | - | not armed | - | - | - | clock | 1944 | **47.42** | - | - | - |
| Battery 1 (esphome) | Reported | **50s** | - | - | not armed | - | - | - | clock | 68597 | - | - | - | 50% |
| Battery 2 (esphome) | Reported | **44s** | - | - | not armed | - | - | - | clock | 66796 | - | - | - | 44% |
| Battery Charge From Solar Dynamic Energy Cost (dynamic_energy_cost) | Reported | **1h** | - | - | not armed | - | - | - | clock | 1475 | - | - | - | - |
| Batwing Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Beetle Peperomia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Begonia Sinbad (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Bett Plug Left (mqtt) | Reported | **86s** | - | - | not armed | - | - | - | clock | 12062 | **117.88** | - | - | - |
| Bett Plug Right (mqtt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 11746 | **116.94** | - | - | - |
| Bett Strip (mqtt) | Reported | **18m** | - | - | not armed | - | - | - | clock | 3102 | **119.53** | - | - | - |
| Birdseye (frigate) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| BKw (tasmota) | Reported | **71s** | - | - | not armed | - | - | - | clock | 23182 | **-61.2** | - | - | - |
| Blue Oil Fern (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Blue Star Fern (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Blue Vanda (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Boiler (mqtt) | Reported | **44m** | - | - | not armed | - | - | - | clock | 712 | **89.04** | - | - | 91% |
| BookStack: Homeassistant Sync (bookstack_sync) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Brassidium orchid (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Button ZigBee (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 37 | **86.7** | - | - | 100% |
| Canna lily (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Chinese Evergreen (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Chinese Hibiscus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Chinese Money Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Claret Hoya (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Coleus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Coleus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Coleus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Coleus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Corn Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Croton (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Cryptanthus Bivittatus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Cryptanthus Zonatus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| CUPRA Tavascan (ELECTRIC_VEHICLES) (octopus_germany) | Reported | **5m** | - | - | not armed | - | - | - | clock | 1320 | - | - | - | 79% |
| Cupra Tavascan (vag_connect) | Reported | **16h** | - | - | not armed | - | - | - | seen | 894 | - | - | - | 79% |
| D9 Max Gen 2 (dreame_vacuum) | Reported | **5m** | - | - | not armed | - | - | - | clock | 1484 | - | - | - | - |
| Dachfenster Wintergarten Links (mqtt) | Reported | **7h** | - | - | not armed | - | - | - | clock | 19 | **112.28** | - | - | 100% |
| Dachfenster Wintergarten Rechts (mqtt) | Reported | **6h** | - | - | not armed | - | - | - | clock | 21 | **44.68** | - | - | 100% |
| Dendrobium (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Dendrobium Berry Oda (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Desk Paludarium Links (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 531 | **48.52** | - | - | - |
| Desk Paludarium Turm Links (mqtt) | Muted (UNAV) | **17m** | - | - | not armed | - | - | - | clock | 257 | **44.56** | - | - | - |
| Desk Paludarium Turm Rechts (mqtt) | Muted (UNAV) | **11m** | - | - | not armed | - | - | - | clock | 402 | **76.92** | - | - | - |
| Dieffenbachia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Dieffenbachia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Dieffenbachia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Ding Dong Tapo (frigate) | Reported | **30s** | - | - | not armed | - | - | - | clock | 33557 | - | - | - | - |
| Doritaenopsis orchid (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Dove Orchid (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Dracaena pinguicula (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Duncan (tuya) | Reported | **3h** | - | - | not armed | - | - | - | clock | 1661 | - | - | - | - |
| Duncan Fenster (mqtt) | Reported | **8h** | - | - | not armed | - | - | - | clock | 16 | **124** | - | - | 98% |
| Duncan Lichtschalter (mqtt) | Reported | **11m** | - | - | not armed | - | - | - | clock | 3441 | **119.08** | - | - | - |
| Dunstabzugshaube (mqtt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 14316 | **60.36** | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Elephant ear (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Elephant ear (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Elephant ear (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Emerald Gem Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| EMQX Broker (mqtt) | Reported | **37s** | - | - | not armed | - | - | - | clock | 10882 | - | - | - | - |
| Enya Schreibtisch (mqtt) | Reported | **17m** | - | - | not armed | - | - | - | clock | 3006 | **119.92** | - | - | - |
| Enyas Iphone (icloud3) | Reported | **59m** | - | - | not armed | - | - | - | clock | 16970 | - | - | - | - |
| esp32 c3 mini - bett nachtlicht (esphome) | Reported | **2m** | - | - | not armed | - | - | - | clock | 3584 | - | - | - | - |
| esp32 c3 mini - goe22-controll (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| esp32 c3 mini - large Paludarium (esphome) | Muted (UNAV) | **30m** | - | - | not armed | - | - | - | clock | 6173 | - | - | - | - |
| esp32 c3 mini - picture light (esphome) | Reported | **3m** | - | - | not armed | - | - | - | clock | 922 | - | - | - | - |
| esp32 c3 mini - Treppenhaus (esphome) | Reported | **3m** | - | - | not armed | - | - | - | clock | 1005 | - | - | - | - |
| esp32 c3 zero - epever (esphome) | Reported | **60s** | - | - | not armed | - | - | - | clock | 7773 | - | - | - | - |
| esp32 c6 zero - paludarium (esphome) | Reported | **3m** | - | - | not armed | - | - | - | clock | 1175 | - | - | - | - |
| esp32 s3 zero - deye8k (esphome) | Reported | **3m** | - | - | not armed | - | - | - | clock | 2976 | **-70.98** | - | - | - |
| Esszimmer Licht (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 265 | **52.11** | - | - | - |
| Esszimmer Tür (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 177 | **69.95** | - | - | 75% |
| Everything Presence Lite f1c0d0 (esphome) | Reported | **2h** | - | - | not armed | - | - | - | clock | 2484 | - | - | - | - |
| EZ1-M (apsystems) | Reported | **23s** | - | - | not armed | - | - | - | clock | 127905 | - | - | - | - |
| False Christmas cactus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| False Shamrock (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Felicity LiFePO4 (esphome) | Reported | **2m** | - | - | not armed | - | - | - | clock | 22107 | - | - | - | 47% |
| Fenster Licht Hinten ZigBee (mqtt) | Reported | **17m** | - | - | not armed | - | - | - | clock | 3037 | **115.58** | - | - | - |
| Fenster Licht Keller (mqtt) | Reported | **26m** | - | - | not armed | - | - | - | clock | 914 | **84.6** | - | - | - |
| Fenster Licht Vorne ZigBee (mqtt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 11474 | **62.99** | - | - | - |
| Fernleaf philodendron (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Fernseher (mqtt) | Reported | **13m** | - | - | not armed | - | - | - | clock | 4019 | **45.19** | - | - | - |
| Field maple (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Fishbone Cactus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Flamingo Lily (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Friendship Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Frigate (frigate) | Reported | **11s** | - | - | not armed | - | - | - | clock | 152152 | - | - | - | - |
| Gang Bewegung (mqtt) | Reported | **47m** | - | - | not armed | - | - | - | clock | 2050 | **151.2** | - | - | 50% |
| Gang Bewegung Keller Tür (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 592 | **162.75** | - | - | 100% |
| Ganglicht ZigBee LED (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 379 | **132.09** | - | - | - |
| Gangsteckdose (mqtt) | Reported | **19m** | - | - | not armed | - | - | - | clock | 251 | **114.96** | - | - | - |
| Garage Door Controller (esphome) | Reported | **3m** | - | - | not armed | - | - | - | clock | 1073 | - | - | - | - |
| Garagedoor ZigBee (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 63 | **175.12** | - | - | 60% |
| Garagentor (tasmota) | Reported | **61s** | - | - | not armed | - | - | - | clock | 7488 | **-73.02** | - | - | - |
| Gartenhaus Technik (mqtt) | Reported | **45m** | - | - | not armed | - | - | - | clock | 398 | **105.68** | - | - | - |
| Gartenhaus USB Switch Zigbee (mqtt) | Reported | **3h** | - | - | not armed | - | - | - | clock | 327 | **87.54** | - | - | - |
| Gefrierschrank (tasmota) | Reported | **63s** | - | - | not armed | - | - | - | clock | 10020 | **-62.48** | - | - | - |
| go-eCharger 252682 (goecharger_mqtt) | Reported | **10s** | - | - | not armed | - | - | - | clock | 3110837 | **-64.96** | - | - | - |
| go-eCharger 270862 (goecharger_mqtt) | Reported | **17s** | - | - | not armed | - | - | - | clock | 3222154 | **-74.53** | - | - | - |
| Golden Pothos (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Grandis (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| GW1100A (ecowitt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 38073 | - | - | - | - |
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
| Gästeklo Fenster (mqtt) | Reported | **5h** | - | - | not armed | - | - | - | clock | 42 | **148.42** | - | - | 100% |
| HA Percyta (ha_percyta) | Reported | **34s** | - | - | not armed | - | - | - | clock | 3652 | - | - | - | - |
| Heizraum Lüfter Abluft (mqtt) | Reported | **14m** | - | - | not armed | - | - | - | clock | 2543 | **88.89** | - | - | - |
| Heizraum Lüfter Zuluft (mqtt) | Reported | **7m** | - | - | not armed | - | - | - | clock | 3527 | **52.92** | - | - | - |
| Heizraum Wasser Sensor ZigBee (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 17 | **92.29** | - | - | 100% |
| Heizung (mqtt) | Reported | **10m** | - | - | not armed | - | - | - | clock | 5694 | **160.11** | - | - | - |
| Heizungsverteiler EG (mqtt) | Reported | **31s** | - | - | not armed | - | - | - | clock | 11988 | **114.24** | - | - | - |
| Heizungsverteiler OG (mqtt) | Reported | **51m** | - | - | not armed | - | - | - | clock | 388 | **88.6** | - | - | - |
| Herd CT Klemme Zigbee (mqtt) | Reported | **65s** | - | - | not armed | - | - | - | clock | 13193 | **23.38** | - | - | - |
| Hobbyraum kleines Fenster (mqtt) | Reported | **7h** | - | - | not armed | - | - | - | clock | 7 | **128** | - | - | 100% |
| Hobbyraum Technik (mqtt) | Reported | **22m** | - | - | not armed | - | - | - | clock | 1214 | **112.07** | - | - | - |
| HomeAssistant (beszel_api) | Reported | **74s** | - | - | not armed | - | - | - | clock | 18130 | - | - | - | - |
| Hooker’s Pitcher Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Hoya (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Hoya fitchii (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| iCloud3 Integration (icloud3) | Reported | **44m** | - | - | not armed | - | - | - | clock | 22090 | - | - | - | - |
| Internet & Server (tasmota) | Reported | **62s** | - | - | not armed | - | - | - | clock | 8785 | **-61** | - | - | - |
| Inverter (solarman) | Reported | **35s** | - | - | not armed | - | - | - | clock | 2105061 | - | - | - | 57% |
| Jewel alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Jewel alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Kaffeemaschine Philips (tasmota) | Reported | **61s** | - | - | not armed | - | - | - | clock | 9955 | **-80.37** | - | - | - |
| Kaffeemaschine Solis (tasmota) | Reported | **62s** | - | - | not armed | - | - | - | clock | 11203 | **-60.09** | - | - | - |
| Kallax Plant Light Zigbee (mqtt) | Reported | **37m** | - | - | not armed | - | - | - | clock | 442 | **114.89** | - | - | - |
| Keller Tapo (frigate) | Reported | **30s** | - | - | not armed | - | - | - | clock | 33284 | - | - | - | - |
| Kinderbad (tuya) | Reported | **55m** | - | - | not armed | - | - | - | clock | 6200 | - | - | - | - |
| Kinderbad Fenster (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 42 | **10.03** | - | - | 100% |
| Kirkii Silver Blue (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Küche (tuya) | Reported | **16m** | - | - | not armed | - | - | - | clock | 8182 | - | - | - | - |
| Küche Wasser Sensor ZigBee (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 18 | **60.19** | - | - | 100% |
| Kühlschrank Draußen (tasmota) | Reported | **63s** | - | - | not armed | - | - | - | clock | 9969 | **-67.94** | - | - | - |
| Kühlschrank Drinnen (tasmota) | Reported | **5m** | - | - | not armed | - | - | - | clock | 12178 | **-82.22** | - | - | - |
| L10s Ultra Gen 3 (dreame_vacuum) | Reported | **9m** | - | - | not armed | - | - | - | clock | 602 | - | - | - | - |
| Laceleaf Japanese Maple (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Lacy Rabbit's Foot Fern (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| LED Strip Local (tuya_local) | Reported | **45s** | - | - | not armed | - | - | - | clock | 3460 | - | - | - | - |
| LENOVO Lenovo TB-J606F (esphome) | Reported | **2m** | - | - | not armed | - | - | - | clock | 6249 | - | - | - | 43% |
| Mesh_24EB (cudy_router) | Reported | **2m** | - | - | not armed | - | - | - | clock | 12139 | - | - | - | - |
| Mesh_69F2 (cudy_router) | Reported | **3m** | - | - | not armed | - | - | - | clock | 6781 | - | - | - | - |
| MG MG4 ELECTRIC LSJWH4097RN105299 (mqtt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 47 | - | - | - | 94.7% |
| Mikrowelle (mqtt) | Reported | **7m** | - | - | not armed | - | - | - | clock | 6401 | **117.95** | - | - | - |
| Mistletoe Cactus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Money Tree (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Monstera (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Moth orchid (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Mother-in-law’s tongue (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Musa Dwarf Cavendish (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Müllsteckdose (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 532 | **73.56** | - | - | - |
| Neoregelia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Nous Chair Sensor ZigBee (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 7 | **132** | - | - | 87% |
| O2 Router (mqtt) | Reported | **37s** | - | - | not armed | - | - | - | clock | 13108 | **244** | - | - | - |
| Oncidium Tiny Twinkle 'Fragrance Fantasy' (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Orangina (tuya_local) | Reported | **3m** | - | - | not armed | - | - | - | clock | 3528 | - | - | - | - |
| Parlor Palm (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Phalenopsis 'Dora Blue' (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Phalenopsis Biondora (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Phalenopsis Hornglin Vicky 'variegata' (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Phalenopsis Odorion (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Phalenopsis Schilleriana x sib 'Prince' (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Philodendron (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Philodendron (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Philodendron (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Philodendron billietiae (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Philodendron campii (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Philodendron gigas (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Philodendron plowmanii (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Philodendron Subhastatum (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Pink Quill (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Pink Vanda (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Pitcher Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Pitcher Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Plant Tent (mqtt) | Reported | **10m** | - | - | not armed | - | - | - | clock | 3847 | **112.21** | - | - | - |
| Plant Tent Fan (mqtt) | Reported | **47m** | - | - | not armed | - | - | - | clock | 398 | **112.48** | - | - | - |
| Polka Dot Begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Polka dot begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Polka Dot Begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Ponytail Palm (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Pool Pumpe (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pool Temperature ZigBee (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 84 | **91.7** | - | - | 36% |
| Poolregenwasserpumpe (tuya_local) | Reported | **56s** | - | - | not armed | - | - | - | clock | 10626 | - | - | - | - |
| Porcelain Flower (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Rain Sun Flower (mqtt) | Reported | **5h** | - | - | not armed | - | - | - | clock | 3925 | **119.25** | - | - | 90% |
| RaspberryPi (beszel_api) | Reported | **74s** | - | - | not armed | - | - | - | clock | 14504 | - | - | - | - |
| Raven ZZ (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Red Bristle Philodendron (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Regal_Planzen (mqtt) | Reported | **40m** | - | - | not armed | - | - | - | clock | 6066 | - | - | - | - |
| Regenwasserpumpe (tasmota) | Reported | **62s** | - | - | not armed | - | - | - | clock | 13848 | **-59.91** | - | - | - |
| Renault Zoe (renault) | Reported | **12m** | - | - | not armed | - | - | - | clock | 2036 | - | - | - | 74% |
| Rex Begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Rice cactus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| rp2040-paludarium (esphome) | Muted (UNAV) | **2m** | - | - | not armed | - | - | - | clock | 1526 | - | - | - | - |
| Rubber Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Rubber Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Rubber Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| S3 Zero - Kallax Licht (esphome) | Reported | **3m** | - | - | not armed | - | - | - | clock | 942 | - | - | - | - |
| s3-zero-lichtschranke (esphome) | Reported | **2m** | - | - | not armed | - | - | - | clock | 1229 | - | - | - | - |
| Sago Palm (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Samurai dwarf (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Samurai dwarf (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Satin Pothos (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Sauger (tasmota) | Reported | **62s** | - | - | not armed | - | - | - | clock | 23426 | **-71.98** | - | - | - |
| scb (kostal_plenticore) | Reported | **14s** | - | - | not armed | - | - | - | clock | 152278 | - | - | - | - |
| Schlafzimmer Fenster (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 28 | **88.18** | - | - | 81% |
| Schlafzimmer Treppenbeleuchtung ZigBee (mqtt) | Reported | **19m** | - | - | not armed | - | - | - | clock | 2338 | **44.47** | - | - | - |
| Schreibtisch Links (mqtt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 12576 | **54.83** | - | - | - |
| Schreibtisch Links Power Strip (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 361 | **95.78** | - | - | - |
| Schreibtisch Rechts (mqtt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 11268 | **40.01** | - | - | - |
| Schreibtisch Rechts Power Strip (mqtt) | Reported | **45m** | - | - | not armed | - | - | - | clock | 481 | **37.29** | - | - | - |
| Scindapsus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Sensation peace lily (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Server Plug (mqtt) | Reported | **20m** | - | - | not armed | - | - | - | clock | 1588 | **240** | - | - | - |
| Shawn (sunseeker) | Reported | **8h** | - | - | not armed | - | - | - | clock | 150 | - | - | - | 92% |
| Silver Squill (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Silver Squill (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Smart Meter (mqtt) | Reported | **11s** | - | - | not armed | - | - | - | clock | 21761 | - | - | - | - |
| Smart Tank 7000 series (hp_printer) | Muted (UNAV) | **70s** | - | - | not armed | - | - | - | clock | 11780 | - | - | - | - |
| Smart Valve controller (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Snake plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Snake plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Snake plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Snake Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Snake plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Snake plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Solar Forecast Energy AI (solar_forecast_eai) | Reported | **31s** | - | - | not armed | - | - | - | clock | 198116 | - | - | - | - |
| Solar Forecast GPM (grid_price_monitor) | Reported | **5m** | - | - | not armed | - | - | - | clock | 4747 | - | - | - | - |
| Solar Forecast ML (solar_forecast_ml) | Reported | **31s** | - | - | not armed | - | - | - | clock | 46950 | - | - | - | - |
| Solar Forecast STATS (sfml_stats) | Reported | **19s** | - | - | not armed | - | - | - | clock | 24323 | - | - | - | - |
| Solar To Home Dynamic Energy Cost (dynamic_energy_cost) | Reported | **1h** | - | - | not armed | - | - | - | clock | 15186 | - | - | - | - |
| Soundmaster NR850 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Spider Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Spider Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Spülmaschine (ha_washdata) | Reported | **30s** | - | - | not armed | - | - | - | clock | 90586 | - | - | - | - |
| Spülmaschine (tasmota) | Reported | **3m** | - | - | not armed | - | - | - | clock | 54340 | **-61** | - | - | - |
| Staghorn Fern (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Staghorn Fern (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Staghorn Fern (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Stephans Iphone (icloud3) | Reported | **53m** | - | - | not armed | - | - | - | clock | 8835 | - | - | - | - |
| Strimmer (esphome) | Reported | **32m** | - | - | not armed | - | - | - | clock | 1153 | - | - | - | - |
| String of Hearts (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| String of Pearls (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Striped Begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Striped Begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Sun Changing begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Sunlight Intensity (sunlight_intensity) | Reported | **9m** | - | - | not armed | - | - | - | clock | 1448 | - | - | - | - |
| T&H Bad ZigBee (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 278 | **89.02** | - | - | 100% |
| T&H Duncan Zigbee (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 196 | **55.51** | - | - | 100% |
| T&H Garage Gefrierschrank ZigBee (mqtt) | Reported | **15m** | - | - | not armed | - | - | - | clock | 341 | - | - | - | 100% |
| T&H Garage ZigBee (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 78 | **173.35** | - | - | 38% |
| T&H Gefrierschrank Keller ZigBee (mqtt) | Reported | **55m** | - | - | not armed | - | - | - | clock | 167 | **82.13** | - | - | 100% |
| T&H Gästeklo Zigbee (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 139 | **240** | - | - | 100% |
| T&H Hobbyraum ZigBee (mqtt) | Reported | **5h** | - | - | not armed | - | - | - | clock | 88 | **113.67** | - | - | 100% |
| T&H Kinderbad Zigbee (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 204 | **69.32** | - | - | 100% |
| T&H Kostal Zigbee (mqtt) | Reported | **30m** | - | - | not armed | - | - | - | clock | 175 | **240** | - | - | 100% |
| T&H Kühlschrank Draußen ZigBee (mqtt) | Reported | **43m** | - | - | not armed | - | - | - | clock | 208 | **72.17** | - | - | 43.5% |
| T&H Kühlschrank Drinnen ZigBee (mqtt) | Reported | **45m** | - | - | not armed | - | - | - | clock | 189 | **51.94** | - | - | 86.5% |
| T&H Kühlschrank Keller ZigBee (mqtt) | Reported | **28m** | - | - | not armed | - | - | - | clock | 505 | **85.65** | - | - | 100% |
| T&H Terra LO (mqtt) | Reported | **30m** | - | - | not armed | - | - | - | clock | 247 | **125.66** | - | - | 100% |
| T&H Terra LU (mqtt) | Reported | **30m** | - | - | not armed | - | - | - | clock | 199 | **120.08** | - | - | 100% |
| T&H Terra RO (mqtt) | Reported | **30m** | - | - | not armed | - | - | - | clock | 214 | **120.99** | - | - | 100% |
| T&H Terra RU (mqtt) | Reported | **30m** | - | - | not armed | - | - | - | clock | 200 | **128** | - | - | 100% |
| T&H Waschküche ZigBee (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 182 | **11.98** | - | - | 100% |
| T&H Weinkeller ZigBee (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 59 | **160.57** | - | - | 56% |
| Tavascan (tibber) | Reported | **3m** | - | - | not armed | - | - | - | clock | 9050 | - | - | - | 79% |
| Terrarium Controller (mqtt) | Reported | **40m** | - | - | not armed | - | - | - | clock | 647 | **34.91** | - | - | - |
| Terrasse Tapo (frigate) | Reported | **16s** | - | - | not armed | - | - | - | clock | 33431 | - | - | - | - |
| Tibber Pulse+Bridge (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Tibber Pulse+Bridge \[local push\] (tibber_local) | Muted (BAT) | **42s** | - | - | not armed | - | - | - | clock | 645012 | - | - | - | **0%** |
| Treppe LED Lichterkette Zigbee (mqtt) | Reported | **8m** | - | - | not armed | - | - | - | clock | 2786 | **192.01** | - | - | - |
| Treppenhaus (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 1305 | **88.2** | - | - | 100% |
| Trockner & Waschmaschine Button (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 14 | **164.05** | - | - | 100% |
| Trockner (ha_washdata) | Reported | **18s** | - | - | not armed | - | - | - | clock | 54433 | - | - | - | - |
| Trockner (tasmota) | Reported | **18s** | - | - | not armed | - | - | - | clock | 36267 | **-57.84** | - | - | - |
| Ugreen Nas (beszel_api) | Reported | **74s** | - | - | not armed | - | - | - | clock | 34447 | - | - | - | - |
| Umbrella Tree (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Ups0 (nut) | Reported | **12m** | - | - | not armed | - | - | - | clock | 8778 | - | - | - | 100% |
| US2000 (nut) | Reported | **56m** | - | - | not armed | - | - | - | clock | 420 | - | - | - | 100% |
| Vanilla Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Vanilla Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Variegated Giant Pothos (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Variegated ivy (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Variegated lance leaf pothos (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Variegated Peace Lily (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Velux WLR 160 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Velvet Cardboard Anthurium (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Velvet Leaf Philodendron (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Waschküche Fenster (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 21 | **160.1** | - | - | 100% |
| Waschmaschine (ha_washdata) | Reported | **19s** | - | - | not armed | - | - | - | clock | 61695 | - | - | - | - |
| Waschmaschine (tasmota) | Reported | **21s** | - | - | not armed | - | - | - | clock | 36277 | **-59** | - | - | - |
| Watermeter (homewizard) | Reported | **44s** | - | - | not armed | - | - | - | clock | 43448 | - | - | - | - |
| Weeping Fig (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Weihnachtsbaum ZigBee (mqtt) | Reported | **11m** | - | - | not armed | - | - | - | clock | 3647 | **66.28** | - | - | - |
| Whale fin snake plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| White IR Sender (mqtt) | Reported | **8h** | - | - | not armed | - | - | - | clock | 11 | **132** | - | - | 54% |
| Wintergarten Plant Light (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Wintergarten Tür (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 104 | **53.76** | - | - | 100% |
| Wohnzimmer (tuya) | Reported | **18m** | - | - | not armed | - | - | - | clock | 9884 | - | - | - | - |
| Wohnzimmer Pflanzenlampe (mqtt) | Reported | **16m** | - | - | not armed | - | - | - | clock | 1028 | **64.12** | - | - | - |
| ZbDongel M21 Router Garage (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 41 | **171.14** | - | - | - |
| ZbDongel M21 Router Gartenhaus (mqtt) | Reported | **3h** | - | - | not armed | - | - | - | clock | 83 | **93.96** | - | - | - |
| Zirkulationspumpe ZigBee (mqtt) | Reported | **9m** | - | - | not armed | - | - | - | clock | 2248 | **48.55** | - | - | - |
| Zz Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |
| Zz Zenzi (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 362 | - | - | - | - |

348 watched devices.
