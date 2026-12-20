# Device Sentinel v0.31.12 Learned Statistics

Written 20 December 2026 at 15:07 (setup)

How to read this file: [The Diagnostic Reports](https://github.com/TheThinkingHome/device_sentinel/wiki/The-Diagnostic-Reports) on the Device Sentinel wiki.

All series read newest first. SIGNAL is each device's daily low, its time-weighted 5th percentile, over the last 30 days. A bad day, one whose low fell below that day's bad-day line, is ~~struck~~; the lowest day is **bold**; a rail-only day shows as a dash. ITS NORMAL and BAD-DAY LINE are today's, the figures the dashboard shows on the device's page: a link is weak on a day its low falls below the bad-day line. A warning sign at the front of the cell marks a device that spoke for three days and said nothing but the rail fill value: a stuck reading that shows as perfect signal and is the opposite, a near-certain fault worth a power cycle or a re-bind. BAT LEVEL is the daily battery level, with any reading at or below the low threshold **bold**. excl means signal-muted: still recorded, not judged.

STATUS is Reported (judged for everything) or Muted with the reason in parentheses: GLB global (all judgment off), BAT battery, SIG signal, FRZ freeze, UNAV unavailable. GLB shows alone; the section reasons combine, Muted (BAT, FRZ). A muted device keeps recording; muting suppresses judgment, not observation.

Rule: a device's freeze window is the shorter of two rhythms, plus the grace margin. TRIMMED is the **Trimmed Maximum**: of the last 14 days' longest gaps, the top 1 are ~~set aside~~ and the longest of the rest is the rhythm. k=1 once a device has 7 daily maxima; below that nothing is trimmed and the window basis is the plain maximum (too few samples to tell an outlier from the rhythm).

LOG-NORMAL is the **Log-Normal Percentile**: from a device's 28th day, over up to its last 42, it works on the logarithm of each day's longest gap, sets aside every day more than 2.5 spreads above or below the mean, again until none is, and takes the mean of the rest plus 1.2816 spreads, the 90th-percentile day; the spread never reads below 0.15. A firmware update, a battery change or a re-pair starts its days again. RULE IN USE names the shorter, with the days it read; WINDOW is the wait judgment uses. DAYS READ / SET ASIDE and TYPICAL / SPREAD are the Log-Normal Percentile's working: TYPICAL is the device's usual longest gap and SPREAD how far its days scatter around it, as a share.

Tunables: grace 300 s, storm 15 devices/2 s (exempt at 10/h), taint debounce 10 min + 10% of window, arming floor 7 days, judge on 14 days, keep 180 days.

## Devices With a Fault (0)

As of 20 December 2026 at 15:07, nothing is frozen, unavailable, unknown, having short drop-outs, low on battery, or railed.

## Learned Statistics

| DEVICE (INTEGRATION) | STATUS | GAPS (K=1) | TRIMMED | LOG-NORMAL | RULE IN USE | WINDOW | DAYS READ / SET ASIDE | TYPICAL / SPREAD | CLOCK | EVENTS | SIGNAL | ITS NORMAL | BAD-DAY LINE | BAT LEVEL (floors alkaline 10% / lithium 20% / rechargeable 20%) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| AC Din Rail Switch (tuya_local) | Reported | **47s** | - | - | not armed | - | - | - | clock | 8618 | - | - | - | - |
| Aeotec Repeater 2 (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 241 | **120.22** | - | - | - |
| Alii Fig (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Alocasia boyceana (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Alocasia Dragons Breath (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Alocasia scalprum (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Aloe Vera (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Aloe Vera (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Amazonian Zebra Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Angel wings (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Angel wings (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Ankleidezimmer Pflanzenlampe (mqtt) | Reported | **17m** | - | - | not armed | - | - | - | clock | 3355 | **107.01** | - | - | - |
| Aqara Vibration & Gilt Sensor (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 258 | **40.53** | - | - | 50% |
| Arrowhead plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 451 | - | - | - | - |
| Arrowhead plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Autos Tapo (frigate) | Reported | **11s** | - | - | not armed | - | - | - | clock | 41987 | - | - | - | - |
| Backofen (tasmota) | Reported | **7m** | - | - | not armed | - | - | - | clock | 50918 | **-48.97** | - | - | - |
| Bad (tuya) | Reported | **53m** | - | - | not armed | - | - | - | clock | 6876 | - | - | - | - |
| Bad Fenster (mqtt) | Reported | **5h** | - | - | not armed | - | - | - | clock | 28 | **36.2** | - | - | 100% |
| Bad Nachtlicht (mqtt) | Reported | **30m** | - | - | not armed | - | - | - | clock | 1479 | **80.23** | - | - | - |
| Bad Spiegellicht (mqtt) | Reported | **10m** | - | - | not armed | - | - | - | clock | 2541 | **47.42** | - | - | - |
| Battery 1 (esphome) | Reported | **50s** | - | - | not armed | - | - | - | clock | 86988 | - | - | - | 56% |
| Battery 2 (esphome) | Reported | **44s** | - | - | not armed | - | - | - | clock | 84942 | - | - | - | 51% |
| Battery Charge From Solar Dynamic Energy Cost (dynamic_energy_cost) | Reported | **1h** | - | - | not armed | - | - | - | clock | 6369 | - | - | - | - |
| Batwing Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Beetle Peperomia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Begonia Sinbad (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Bett Plug Left (mqtt) | Reported | **86s** | - | - | not armed | - | - | - | clock | 15010 | **117.88** | - | - | - |
| Bett Plug Right (mqtt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 14357 | **116.94** | - | - | - |
| Bett Strip (mqtt) | Reported | **18m** | - | - | not armed | - | - | - | clock | 4026 | **119.53** | - | - | - |
| Birdseye (frigate) | Reported | **9m** | - | - | not armed | - | - | - | clock | 448 | - | - | - | - |
| BKw (tasmota) | Reported | **71s** | - | - | not armed | - | - | - | clock | 31948 | **-61.2** | - | - | - |
| Blue Oil Fern (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Blue Star Fern (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Blue Vanda (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Boiler (mqtt) | Reported | **44m** | - | - | not armed | - | - | - | clock | 946 | **89.04** | - | - | 91% |
| BookStack: Homeassistant Sync (bookstack_sync) | Reported | - | - | - | not armed | - | - | - | clock | 469 | - | - | - | - |
| Brassidium orchid (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Button ZigBee (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 45 | **86.7** | - | - | 100% |
| Canna lily (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Chinese Evergreen (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Chinese Hibiscus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Chinese Money Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Claret Hoya (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Coleus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Coleus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Coleus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Coleus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Corn Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Croton (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Cryptanthus Bivittatus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Cryptanthus Zonatus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| CUPRA Tavascan (ELECTRIC_VEHICLES) (octopus_germany) | Reported | **5m** | - | - | not armed | - | - | - | clock | 1630 | - | - | - | 72% |
| Cupra Tavascan (vag_connect) | Reported | **16h** | - | - | not armed | - | - | - | seen | 1189 | - | - | - | 72% |
| D9 Max Gen 2 (dreame_vacuum) | Reported | **5m** | - | - | not armed | - | - | - | clock | 3104 | - | - | - | - |
| Dachfenster Wintergarten Links (mqtt) | Reported | **7h** | - | - | not armed | - | - | - | clock | 23 | **112.28** | - | - | 100% |
| Dachfenster Wintergarten Rechts (mqtt) | Reported | **6h** | - | - | not armed | - | - | - | clock | 28 | **44.68** | - | - | 100% |
| Dendrobium (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Dendrobium Berry Oda (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Desk Paludarium Links (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 747 | **48.52** | - | - | - |
| Desk Paludarium Turm Links (mqtt) | Muted (UNAV) | **17m** | - | - | not armed | - | - | - | clock | 472 | **44.56** | - | - | - |
| Desk Paludarium Turm Rechts (mqtt) | Muted (UNAV) | **11m** | - | - | not armed | - | - | - | clock | 710 | **76.92** | - | - | - |
| Dieffenbachia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Dieffenbachia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Dieffenbachia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Ding Dong Tapo (frigate) | Reported | **30s** | - | - | not armed | - | - | - | clock | 41460 | - | - | - | - |
| Doritaenopsis orchid (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Dove Orchid (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Dracaena pinguicula (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Duncan (tuya) | Reported | **3h** | - | - | not armed | - | - | - | clock | 1898 | - | - | - | - |
| Duncan Fenster (mqtt) | Reported | **8h** | - | - | not armed | - | - | - | clock | 23 | **124** | - | - | 98% |
| Duncan Lichtschalter (mqtt) | Reported | **11m** | - | - | not armed | - | - | - | clock | 4229 | **119.08** | - | - | - |
| Dunstabzugshaube (mqtt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 17791 | **60.36** | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Elephant ear (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Elephant ear (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Elephant ear (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Emerald Gem Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| EMQX Broker (mqtt) | Reported | **37s** | - | - | not armed | - | - | - | clock | 13439 | - | - | - | - |
| Enya Schreibtisch (mqtt) | Reported | **17m** | - | - | not armed | - | - | - | clock | 3748 | **119.92** | - | - | - |
| Enyas Iphone (icloud3) | Reported | **59m** | - | - | not armed | - | - | - | clock | 27207 | - | - | - | - |
| esp32 c3 mini - bett nachtlicht (esphome) | Reported | **2m** | - | - | not armed | - | - | - | clock | 3987 | - | - | - | - |
| esp32 c3 mini - goe22-controll (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| esp32 c3 mini - large Paludarium (esphome) | Muted (UNAV) | **30m** | - | - | not armed | - | - | - | clock | 10556 | - | - | - | - |
| esp32 c3 mini - picture light (esphome) | Reported | **3m** | - | - | not armed | - | - | - | clock | 1156 | - | - | - | - |
| esp32 c3 mini - Treppenhaus (esphome) | Reported | **3m** | - | - | not armed | - | - | - | clock | 1231 | - | - | - | - |
| esp32 c3 zero - epever (esphome) | Reported | **60s** | - | - | not armed | - | - | - | clock | 9891 | - | - | - | - |
| esp32 c6 zero - paludarium (esphome) | Reported | **3m** | - | - | not armed | - | - | - | clock | 1479 | - | - | - | - |
| esp32 s3 zero - deye8k (esphome) | Reported | **3m** | - | - | not armed | - | - | - | clock | 4582 | **-70.98** | - | - | - |
| Esszimmer Licht (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 346 | **52.11** | - | - | - |
| Esszimmer Tür (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 244 | **69.95** | - | - | 75% |
| Everything Presence Lite f1c0d0 (esphome) | Reported | **2h** | - | - | not armed | - | - | - | clock | 4325 | - | - | - | - |
| EZ1-M (apsystems) | Reported | **23s** | - | - | not armed | - | - | - | clock | 157020 | - | - | - | - |
| False Christmas cactus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| False Shamrock (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Felicity LiFePO4 (esphome) | Reported | **2m** | - | - | not armed | - | - | - | clock | 29610 | - | - | - | 53.5% |
| Fenster Licht Hinten ZigBee (mqtt) | Reported | **17m** | - | - | not armed | - | - | - | clock | 3777 | **115.58** | - | - | - |
| Fenster Licht Keller (mqtt) | Reported | **26m** | - | - | not armed | - | - | - | clock | 1209 | **84.6** | - | - | - |
| Fenster Licht Vorne ZigBee (mqtt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 14206 | **62.99** | - | - | - |
| Fernleaf philodendron (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Fernseher (mqtt) | Reported | **13m** | - | - | not armed | - | - | - | clock | 5050 | **45.19** | - | - | - |
| Field maple (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Fishbone Cactus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Flamingo Lily (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Friendship Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Frigate (frigate) | Reported | **11s** | - | - | not armed | - | - | - | clock | 187929 | - | - | - | - |
| Gang Bewegung (mqtt) | Reported | **47m** | - | - | not armed | - | - | - | clock | 3139 | **151.2** | - | - | 50% |
| Gang Bewegung Keller Tür (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 849 | **162.75** | - | - | 100% |
| Ganglicht ZigBee LED (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 549 | **132.09** | - | - | - |
| Gangsteckdose (mqtt) | Reported | **19m** | - | - | not armed | - | - | - | clock | 452 | **114.96** | - | - | - |
| Garage Door Controller (esphome) | Reported | **3m** | - | - | not armed | - | - | - | clock | 1306 | - | - | - | - |
| Garagedoor ZigBee (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 95 | **175.12** | - | - | 60.5% |
| Garagentor (tasmota) | Reported | **61s** | - | - | not armed | - | - | - | clock | 9284 | **-73.02** | - | - | - |
| Gartenhaus Technik (mqtt) | Reported | **45m** | - | - | not armed | - | - | - | clock | 557 | **105.68** | - | - | - |
| Gartenhaus USB Switch Zigbee (mqtt) | Reported | **3h** | - | - | not armed | - | - | - | clock | 405 | **87.54** | - | - | - |
| Gefrierschrank (tasmota) | Reported | **63s** | - | - | not armed | - | - | - | clock | 12326 | **-62.48** | - | - | - |
| go-eCharger 252682 (goecharger_mqtt) | Reported | **10s** | - | - | not armed | - | - | - | clock | 3846803 | **-64.96** | - | - | - |
| go-eCharger 270862 (goecharger_mqtt) | Reported | **17s** | - | - | not armed | - | - | - | clock | 3981004 | **-74.53** | - | - | - |
| Golden Pothos (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Grandis (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| GW1100A (ecowitt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 47019 | - | - | - | - |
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
| Gästeklo Fenster (mqtt) | Reported | **5h** | - | - | not armed | - | - | - | clock | 50 | **148.42** | - | - | 100% |
| HA Percyta (ha_percyta) | Reported | **34s** | - | - | not armed | - | - | - | clock | 4505 | - | - | - | - |
| Heizraum Lüfter Abluft (mqtt) | Reported | **14m** | - | - | not armed | - | - | - | clock | 2979 | **88.89** | - | - | - |
| Heizraum Lüfter Zuluft (mqtt) | Reported | **7m** | - | - | not armed | - | - | - | clock | 4417 | **52.92** | - | - | - |
| Heizraum Wasser Sensor ZigBee (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 21 | **92.29** | - | - | 100% |
| Heizung (mqtt) | Reported | **10m** | - | - | not armed | - | - | - | clock | 6805 | **160.11** | - | - | - |
| Heizungsverteiler EG (mqtt) | Reported | **31s** | - | - | not armed | - | - | - | clock | 15118 | **114.24** | - | - | - |
| Heizungsverteiler OG (mqtt) | Reported | **51m** | - | - | not armed | - | - | - | clock | 454 | **88.6** | - | - | - |
| Herd CT Klemme Zigbee (mqtt) | Reported | **65s** | - | - | not armed | - | - | - | clock | 16202 | **23.38** | - | - | - |
| Hobbyraum kleines Fenster (mqtt) | Reported | **7h** | - | - | not armed | - | - | - | clock | 8 | **128** | - | - | 100% |
| Hobbyraum Technik (mqtt) | Reported | **22m** | - | - | not armed | - | - | - | clock | 1557 | **112.07** | - | - | - |
| HomeAssistant (beszel_api) | Reported | **74s** | - | - | not armed | - | - | - | clock | 22390 | - | - | - | - |
| Hooker’s Pitcher Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Hoya (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Hoya fitchii (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| iCloud3 Integration (icloud3) | Reported | **44m** | - | - | not armed | - | - | - | clock | 22288 | - | - | - | - |
| Internet & Server (tasmota) | Reported | **62s** | - | - | not armed | - | - | - | clock | 10915 | **-61** | - | - | - |
| Inverter (solarman) | Reported | **35s** | - | - | not armed | - | - | - | clock | 2609303 | - | - | - | 64% |
| Jewel alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Jewel alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Kaffeemaschine Philips (tasmota) | Reported | **61s** | - | - | not armed | - | - | - | clock | 13056 | **-80.37** | - | - | - |
| Kaffeemaschine Solis (tasmota) | Reported | **62s** | - | - | not armed | - | - | - | clock | 14472 | **-60.09** | - | - | - |
| Kallax Plant Light Zigbee (mqtt) | Reported | **37m** | - | - | not armed | - | - | - | clock | 550 | **114.89** | - | - | - |
| Keller Tapo (frigate) | Reported | **30s** | - | - | not armed | - | - | - | clock | 41242 | - | - | - | - |
| Kinderbad (tuya) | Reported | **55m** | - | - | not armed | - | - | - | clock | 7223 | - | - | - | - |
| Kinderbad Fenster (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 62 | **10.03** | - | - | 100% |
| Kirkii Silver Blue (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Küche (tuya) | Reported | **16m** | - | - | not armed | - | - | - | clock | 10151 | - | - | - | - |
| Küche Wasser Sensor ZigBee (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 23 | **60.19** | - | - | 100% |
| Kühlschrank Draußen (tasmota) | Reported | **63s** | - | - | not armed | - | - | - | clock | 12264 | **-67.94** | - | - | - |
| Kühlschrank Drinnen (tasmota) | Reported | **5m** | - | - | not armed | - | - | - | clock | 15220 | **-82.22** | - | - | - |
| L10s Ultra Gen 3 (dreame_vacuum) | Reported | **9m** | - | - | not armed | - | - | - | clock | 10683 | - | - | - | - |
| Laceleaf Japanese Maple (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Lacy Rabbit's Foot Fern (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| LED Strip Local (tuya_local) | Reported | **45s** | - | - | not armed | - | - | - | clock | 4273 | - | - | - | - |
| LENOVO Lenovo TB-J606F (esphome) | Reported | **2m** | - | - | not armed | - | - | - | clock | 7483 | - | - | - | 41% |
| Mesh_24EB (cudy_router) | Reported | **2m** | - | - | not armed | - | - | - | clock | 15882 | - | - | - | - |
| Mesh_69F2 (cudy_router) | Reported | **3m** | - | - | not armed | - | - | - | clock | 8373 | - | - | - | - |
| MG MG4 ELECTRIC LSJWH4097RN105299 (mqtt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 571 | - | - | - | 90% |
| Mikrowelle (mqtt) | Reported | **7m** | - | - | not armed | - | - | - | clock | 7228 | **117.95** | - | - | - |
| Mistletoe Cactus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Money Tree (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Monstera (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Moth orchid (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Mother-in-law’s tongue (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Musa Dwarf Cavendish (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Müllsteckdose (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 637 | **73.56** | - | - | - |
| Neoregelia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Nous Chair Sensor ZigBee (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 10 | **132** | - | - | 87% |
| O2 Router (mqtt) | Reported | **37s** | - | - | not armed | - | - | - | clock | 16428 | **244** | - | - | - |
| Oncidium Tiny Twinkle 'Fragrance Fantasy' (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Orangina (tuya_local) | Reported | **3m** | - | - | not armed | - | - | - | clock | 4348 | - | - | - | - |
| Parlor Palm (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Phalenopsis 'Dora Blue' (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Phalenopsis Biondora (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Phalenopsis Hornglin Vicky 'variegata' (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Phalenopsis Odorion (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Phalenopsis Schilleriana x sib 'Prince' (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Philodendron (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Philodendron (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Philodendron (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Philodendron billietiae (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Philodendron campii (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Philodendron gigas (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Philodendron plowmanii (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Philodendron Subhastatum (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Pink Quill (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Pink Vanda (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Pitcher Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 451 | - | - | - | - |
| Pitcher Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 450 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 451 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 451 | - | - | - | - |
| Plant Tent (mqtt) | Reported | **10m** | - | - | not armed | - | - | - | clock | 5057 | **112.21** | - | - | - |
| Plant Tent Fan (mqtt) | Reported | **47m** | - | - | not armed | - | - | - | clock | 499 | **112.48** | - | - | - |
| Polka Dot Begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Polka dot begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Polka Dot Begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Ponytail Palm (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Pool Pumpe (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pool Temperature ZigBee (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 107 | **91.7** | - | - | 36% |
| Poolregenwasserpumpe (tuya_local) | Reported | **56s** | - | - | not armed | - | - | - | clock | 13185 | - | - | - | - |
| Porcelain Flower (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 454 | - | - | - | - |
| Rain Sun Flower (mqtt) | Reported | **5h** | - | - | not armed | - | - | - | clock | 5210 | **119.25** | - | - | 90% |
| RaspberryPi (beszel_api) | Reported | **74s** | - | - | not armed | - | - | - | clock | 17912 | - | - | - | - |
| Raven ZZ (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Red Bristle Philodendron (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Regal_Planzen (mqtt) | Reported | **40m** | - | - | not armed | - | - | - | clock | 9244 | - | - | - | - |
| Regenwasserpumpe (tasmota) | Reported | **62s** | - | - | not armed | - | - | - | clock | 17591 | **-59.91** | - | - | - |
| Renault Zoe (renault) | Reported | **12m** | - | - | not armed | - | - | - | clock | 2526 | - | - | - | 74% |
| Rex Begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Rice cactus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| rp2040-paludarium (esphome) | Muted (UNAV) | **2m** | - | - | not armed | - | - | - | clock | 2495 | - | - | - | - |
| Rubber Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Rubber Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Rubber Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| S3 Zero - Kallax Licht (esphome) | Reported | **3m** | - | - | not armed | - | - | - | clock | 1177 | - | - | - | - |
| s3-zero-lichtschranke (esphome) | Reported | **2m** | - | - | not armed | - | - | - | clock | 1740 | - | - | - | - |
| Sago Palm (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Samurai dwarf (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Samurai dwarf (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 450 | - | - | - | - |
| Satin Pothos (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Sauger (tasmota) | Reported | **62s** | - | - | not armed | - | - | - | clock | 32029 | **-71.98** | - | - | - |
| scb (kostal_plenticore) | Reported | **14s** | - | - | not armed | - | - | - | clock | 188062 | - | - | - | - |
| Schlafzimmer Fenster (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 41 | **88.18** | - | - | 81% |
| Schlafzimmer Treppenbeleuchtung ZigBee (mqtt) | Reported | **19m** | - | - | not armed | - | - | - | clock | 3008 | **44.47** | - | - | - |
| Schreibtisch Links (mqtt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 15483 | **54.83** | - | - | - |
| Schreibtisch Links Power Strip (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 463 | **95.78** | - | - | - |
| Schreibtisch Rechts (mqtt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 13893 | **40.01** | - | - | - |
| Schreibtisch Rechts Power Strip (mqtt) | Reported | **45m** | - | - | not armed | - | - | - | clock | 601 | **37.29** | - | - | - |
| Scindapsus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Sensation peace lily (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Server Plug (mqtt) | Reported | **20m** | - | - | not armed | - | - | - | clock | 1970 | **240** | - | - | - |
| Shawn (sunseeker) | Reported | **8h** | - | - | not armed | - | - | - | clock | 180 | - | - | - | 92% |
| Silver Squill (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Silver Squill (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Smart Meter (mqtt) | Reported | **11s** | - | - | not armed | - | - | - | clock | 26879 | - | - | - | - |
| Smart Tank 7000 series (hp_printer) | Muted (UNAV) | **70s** | - | - | not armed | - | - | - | clock | 15874 | - | - | - | - |
| Smart Valve controller (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Snake plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Snake plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Snake plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Snake Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Snake plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Snake plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Solar Forecast Energy AI (solar_forecast_eai) | Reported | **31s** | - | - | not armed | - | - | - | clock | 245800 | - | - | - | - |
| Solar Forecast GPM (grid_price_monitor) | Reported | **5m** | - | - | not armed | - | - | - | clock | 5852 | - | - | - | - |
| Solar Forecast ML (solar_forecast_ml) | Reported | **31s** | - | - | not armed | - | - | - | clock | 74388 | - | - | - | - |
| Solar Forecast STATS (sfml_stats) | Reported | **19s** | - | - | not armed | - | - | - | clock | 30035 | - | - | - | - |
| Solar To Home Dynamic Energy Cost (dynamic_energy_cost) | Reported | **1h** | - | - | not armed | - | - | - | clock | 28155 | - | - | - | - |
| Soundmaster NR850 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Spider Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Spider Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Spülmaschine (ha_washdata) | Reported | **30s** | - | - | not armed | - | - | - | clock | 111919 | - | - | - | - |
| Spülmaschine (tasmota) | Reported | **3m** | - | - | not armed | - | - | - | clock | 67135 | **-61** | - | - | - |
| Staghorn Fern (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Staghorn Fern (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Staghorn Fern (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Stephans Iphone (icloud3) | Reported | **53m** | - | - | not armed | - | - | - | clock | 12978 | - | - | - | - |
| Strimmer (esphome) | Reported | **32m** | - | - | not armed | - | - | - | clock | 1208 | - | - | - | - |
| String of Hearts (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| String of Pearls (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Striped Begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Striped Begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Sun Changing begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Sunlight Intensity (sunlight_intensity) | Reported | **9m** | - | - | not armed | - | - | - | clock | 1788 | - | - | - | - |
| T&H Bad ZigBee (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 506 | **89.02** | - | - | 100% |
| T&H Duncan Zigbee (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 271 | **55.51** | - | - | 100% |
| T&H Garage Gefrierschrank ZigBee (mqtt) | Reported | **15m** | - | - | not armed | - | - | - | clock | 416 | - | - | - | 100% |
| T&H Garage ZigBee (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 99 | **173.35** | - | - | 38% |
| T&H Gefrierschrank Keller ZigBee (mqtt) | Reported | **55m** | - | - | not armed | - | - | - | clock | 202 | **82.13** | - | - | 100% |
| T&H Gästeklo Zigbee (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 190 | **240** | - | - | 100% |
| T&H Hobbyraum ZigBee (mqtt) | Reported | **5h** | - | - | not armed | - | - | - | clock | 112 | **113.67** | - | - | 100% |
| T&H Kinderbad Zigbee (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 273 | **69.32** | - | - | 100% |
| T&H Kostal Zigbee (mqtt) | Reported | **30m** | - | - | not armed | - | - | - | clock | 241 | **240** | - | - | 100% |
| T&H Kühlschrank Draußen ZigBee (mqtt) | Reported | **43m** | - | - | not armed | - | - | - | clock | 263 | **72.17** | - | - | 43.5% |
| T&H Kühlschrank Drinnen ZigBee (mqtt) | Reported | **45m** | - | - | not armed | - | - | - | clock | 241 | **51.94** | - | - | 86.5% |
| T&H Kühlschrank Keller ZigBee (mqtt) | Reported | **28m** | - | - | not armed | - | - | - | clock | 636 | **85.65** | - | - | 100% |
| T&H Terra LO (mqtt) | Reported | **30m** | - | - | not armed | - | - | - | clock | 340 | **125.66** | - | - | 100% |
| T&H Terra LU (mqtt) | Reported | **30m** | - | - | not armed | - | - | - | clock | 258 | **120.08** | - | - | 100% |
| T&H Terra RO (mqtt) | Reported | **30m** | - | - | not armed | - | - | - | clock | 286 | **120.99** | - | - | 100% |
| T&H Terra RU (mqtt) | Reported | **30m** | - | - | not armed | - | - | - | clock | 254 | **128** | - | - | 100% |
| T&H Waschküche ZigBee (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 219 | **11.98** | - | - | 100% |
| T&H Weinkeller ZigBee (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 74 | **160.57** | - | - | 56% |
| Tavascan (tibber) | Reported | **3m** | - | - | not armed | - | - | - | clock | 11180 | - | - | - | 72% |
| Terrarium Controller (mqtt) | Reported | **40m** | - | - | not armed | - | - | - | clock | 854 | **34.91** | - | - | - |
| Terrasse Tapo (frigate) | Reported | **16s** | - | - | not armed | - | - | - | clock | 41409 | - | - | - | - |
| Tibber Pulse+Bridge (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Tibber Pulse+Bridge \[local push\] (tibber_local) | Muted (BAT) | **42s** | - | - | not armed | - | - | - | clock | 797445 | - | - | - | **0%** |
| Treppe LED Lichterkette Zigbee (mqtt) | Reported | **8m** | - | - | not armed | - | - | - | clock | 3061 | **192.01** | - | - | - |
| Treppenhaus (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 2235 | **88.2** | - | - | 100% |
| Trockner & Waschmaschine Button (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 18 | **164.05** | - | - | 100% |
| Trockner (ha_washdata) | Reported | **18s** | - | - | not armed | - | - | - | clock | 67222 | - | - | - | - |
| Trockner (tasmota) | Reported | **18s** | - | - | not armed | - | - | - | clock | 44797 | **-57.84** | - | - | - |
| Ugreen Nas (beszel_api) | Reported | **74s** | - | - | not armed | - | - | - | clock | 42541 | - | - | - | - |
| Umbrella Tree (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Ups0 (nut) | Reported | **12m** | - | - | not armed | - | - | - | clock | 10647 | - | - | - | 100% |
| US2000 (nut) | Reported | **56m** | - | - | not armed | - | - | - | clock | 556 | - | - | - | 100% |
| Vanilla Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Vanilla Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Variegated Giant Pothos (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Variegated ivy (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Variegated lance leaf pothos (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Variegated Peace Lily (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Velux WLR 160 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Velvet Cardboard Anthurium (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Velvet Leaf Philodendron (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Waschküche Fenster (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 26 | **160.1** | - | - | 100% |
| Waschmaschine (ha_washdata) | Reported | **19s** | - | - | not armed | - | - | - | clock | 76204 | - | - | - | - |
| Waschmaschine (tasmota) | Reported | **21s** | - | - | not armed | - | - | - | clock | 44807 | **-59** | - | - | - |
| Watermeter (homewizard) | Reported | **44s** | - | - | not armed | - | - | - | clock | 53664 | - | - | - | - |
| Weeping Fig (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 452 | - | - | - | - |
| Weihnachtsbaum ZigBee (mqtt) | Reported | **11m** | - | - | not armed | - | - | - | clock | 5700 | **66.28** | - | - | - |
| Whale fin snake plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| White IR Sender (mqtt) | Reported | **8h** | - | - | not armed | - | - | - | clock | 20 | **132** | - | - | 100% |
| Wintergarten Plant Light (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Wintergarten Tür (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 132 | **53.76** | - | - | 100% |
| Wohnzimmer (tuya) | Reported | **18m** | - | - | not armed | - | - | - | clock | 11528 | - | - | - | - |
| Wohnzimmer Pflanzenlampe (mqtt) | Reported | **16m** | - | - | not armed | - | - | - | clock | 1341 | **64.12** | - | - | - |
| ZbDongel M21 Router Garage (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 60 | **171.14** | - | - | - |
| ZbDongel M21 Router Gartenhaus (mqtt) | Reported | **3h** | - | - | not armed | - | - | - | clock | 109 | **93.96** | - | - | - |
| Zirkulationspumpe ZigBee (mqtt) | Reported | **9m** | - | - | not armed | - | - | - | clock | 2768 | **48.55** | - | - | - |
| Zz Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |
| Zz Zenzi (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 453 | - | - | - | - |

348 watched devices.
