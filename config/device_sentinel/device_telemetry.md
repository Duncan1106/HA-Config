# Device Sentinel v0.31.12 Learned Statistics

Written 20 December 2026 at 00:00 (manual)

How to read this file: [The Diagnostic Reports](https://github.com/TheThinkingHome/device_sentinel/wiki/The-Diagnostic-Reports) on the Device Sentinel wiki.

All series read newest first. SIGNAL is each device's daily low, its time-weighted 5th percentile, over the last 30 days. A bad day, one whose low fell below that day's bad-day line, is ~~struck~~; the lowest day is **bold**; a rail-only day shows as a dash. ITS NORMAL and BAD-DAY LINE are today's, the figures the dashboard shows on the device's page: a link is weak on a day its low falls below the bad-day line. A warning sign at the front of the cell marks a device that spoke for three days and said nothing but the rail fill value: a stuck reading that shows as perfect signal and is the opposite, a near-certain fault worth a power cycle or a re-bind. BAT LEVEL is the daily battery level, with any reading at or below the low threshold **bold**. excl means signal-muted: still recorded, not judged.

STATUS is Reported (judged for everything) or Muted with the reason in parentheses: GLB global (all judgment off), BAT battery, SIG signal, FRZ freeze, UNAV unavailable. GLB shows alone; the section reasons combine, Muted (BAT, FRZ). A muted device keeps recording; muting suppresses judgment, not observation.

Rule: a device's freeze window is the shorter of two rhythms, plus the grace margin. TRIMMED is the **Trimmed Maximum**: of the last 14 days' longest gaps, the top 1 are ~~set aside~~ and the longest of the rest is the rhythm. k=1 once a device has 7 daily maxima; below that nothing is trimmed and the window basis is the plain maximum (too few samples to tell an outlier from the rhythm).

LOG-NORMAL is the **Log-Normal Percentile**: from a device's 28th day, over up to its last 42, it works on the logarithm of each day's longest gap, sets aside every day more than 2.5 spreads above or below the mean, again until none is, and takes the mean of the rest plus 1.2816 spreads, the 90th-percentile day; the spread never reads below 0.15. A firmware update, a battery change or a re-pair starts its days again. RULE IN USE names the shorter, with the days it read; WINDOW is the wait judgment uses. DAYS READ / SET ASIDE and TYPICAL / SPREAD are the Log-Normal Percentile's working: TYPICAL is the device's usual longest gap and SPREAD how far its days scatter around it, as a share.

From Dec 19 08:51: 0 device(s) waited on the Trimmed Maximum and 0 on the Log-Normal Percentile at the fold; 0 frozen listing(s) were made under the Log-Normal Percentile, 0 of them by a device that spoke again before the Trimmed Maximum would have listed it.

Tunables: grace 300 s, storm 15 devices/2 s (exempt at 10/h), taint debounce 10 min + 10% of window, arming floor 7 days, judge on 14 days, keep 180 days.

## Devices With a Fault (0)

As of 20 December 2026 at 00:00, nothing is frozen, unavailable, unknown, having short drop-outs, low on battery, or railed.

## Learned Statistics

| DEVICE (INTEGRATION) | STATUS | GAPS (K=1) | TRIMMED | LOG-NORMAL | RULE IN USE | WINDOW | DAYS READ / SET ASIDE | TYPICAL / SPREAD | CLOCK | EVENTS | SIGNAL | ITS NORMAL | BAD-DAY LINE | BAT LEVEL (floors alkaline 10% / lithium 20% / rechargeable 20%) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| AC Din Rail Switch (tuya_local) | Reported | **47s** | - | - | not armed | - | - | - | clock | 5130 | - | - | - | - |
| Aeotec Repeater 2 (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 135 | **120.22** | - | - | - |
| Alii Fig (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Alocasia boyceana (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Alocasia Dragons Breath (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Alocasia scalprum (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Aloe Vera (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Aloe Vera (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Amazonian Zebra Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Angel wings (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Angel wings (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Ankleidezimmer Pflanzenlampe (mqtt) | Reported | **17m** | - | - | not armed | - | - | - | clock | 1724 | **107.01** | - | - | - |
| Aqara Vibration & Gilt Sensor (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 159 | **40.53** | - | - | 50% |
| Arrowhead plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Arrowhead plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Autos Tapo (frigate) | Reported | **11s** | - | - | not armed | - | - | - | clock | 25128 | - | - | - | - |
| Backofen (tasmota) | Reported | **7m** | - | - | not armed | - | - | - | clock | 32650 | **-48.97** | - | - | - |
| Bad (tuya) | Reported | **53m** | - | - | not armed | - | - | - | clock | 3668 | - | - | - | - |
| Bad Fenster (mqtt) | Reported | **5h** | - | - | not armed | - | - | - | clock | 14 | **36.2** | - | - | 100% |
| Bad Nachtlicht (mqtt) | Reported | **30m** | - | - | not armed | - | - | - | clock | 856 | **80.23** | - | - | - |
| Bad Spiegellicht (mqtt) | Reported | **10m** | - | - | not armed | - | - | - | clock | 1547 | **47.42** | - | - | - |
| Battery 1 (esphome) | Reported | **50s** | - | - | not armed | - | - | - | clock | 55920 | - | - | - | 31% |
| Battery 2 (esphome) | Reported | **44s** | - | - | not armed | - | - | - | clock | 54885 | - | - | - | 24% |
| Battery Charge From Solar Dynamic Energy Cost (dynamic_energy_cost) | Reported | **1h** | - | - | not armed | - | - | - | clock | 1459 | - | - | - | - |
| Batwing Alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Beetle Peperomia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Begonia Sinbad (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Bett Plug Left (mqtt) | Reported | **86s** | - | - | not armed | - | - | - | clock | 9023 | **117.88** | - | - | - |
| Bett Plug Right (mqtt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 8450 | **116.94** | - | - | - |
| Bett Strip (mqtt) | Reported | **18m** | - | - | not armed | - | - | - | clock | 2199 | **119.53** | - | - | - |
| Birdseye (frigate) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| BKw (tasmota) | Reported | **71s** | - | - | not armed | - | - | - | clock | 17422 | **-61.2** | - | - | - |
| Blue Oil Fern (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Blue Star Fern (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Blue Vanda (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Boiler (mqtt) | Reported | **44m** | - | - | not armed | - | - | - | clock | 618 | **89.04** | - | - | 91% |
| BookStack: Homeassistant Sync (bookstack_sync) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Brassidium orchid (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Button ZigBee (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 28 | **86.7** | - | - | 100% |
| Canna lily (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Chinese Evergreen (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Chinese Hibiscus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Chinese Money Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Claret Hoya (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Coleus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Coleus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Coleus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Coleus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Corn Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Croton (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Cryptanthus Bivittatus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Cryptanthus Zonatus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| CUPRA Tavascan (ELECTRIC_VEHICLES) (octopus_germany) | Reported | **5m** | - | - | not armed | - | - | - | clock | 970 | - | - | - | 79% |
| Cupra Tavascan (vag_connect) | Reported | **16h** | - | - | not armed | - | - | - | seen | 729 | - | - | - | 81% |
| D9 Max Gen 2 (dreame_vacuum) | Reported | **5m** | - | - | not armed | - | - | - | clock | 1062 | - | - | - | - |
| Dachfenster Wintergarten Links (mqtt) | Reported | **7h** | - | - | not armed | - | - | - | clock | 14 | **112.28** | - | - | 100% |
| Dachfenster Wintergarten Rechts (mqtt) | Reported | **6h** | - | - | not armed | - | - | - | clock | 16 | **44.68** | - | - | 100% |
| Dendrobium (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Dendrobium Berry Oda (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Desk Paludarium Links (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 434 | **48.52** | - | - | - |
| Desk Paludarium Turm Links (mqtt) | Muted (UNAV) | **17m** | - | - | not armed | - | - | - | clock | 257 | **44.56** | - | - | - |
| Desk Paludarium Turm Rechts (mqtt) | Muted (UNAV) | **11m** | - | - | not armed | - | - | - | clock | 402 | **76.92** | - | - | - |
| Dieffenbachia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Dieffenbachia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Dieffenbachia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Ding Dong Tapo (frigate) | Reported | **30s** | - | - | not armed | - | - | - | clock | 24768 | - | - | - | - |
| Doritaenopsis orchid (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Dove Orchid (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Dracaena pinguicula (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Duncan (tuya) | Reported | **3h** | - | - | not armed | - | - | - | clock | 1375 | - | - | - | - |
| Duncan Fenster (mqtt) | Reported | **8h** | - | - | not armed | - | - | - | clock | 15 | **124** | - | - | 98% |
| Duncan Lichtschalter (mqtt) | Reported | **11m** | - | - | not armed | - | - | - | clock | 2601 | **119.08** | - | - | - |
| Dunstabzugshaube (mqtt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 10853 | **60.36** | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Elephant ear (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Elephant ear (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Elephant ear (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Emerald Gem Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| EMQX Broker (mqtt) | Reported | **37s** | - | - | not armed | - | - | - | clock | 8002 | - | - | - | - |
| Enya Schreibtisch (mqtt) | Reported | **17m** | - | - | not armed | - | - | - | clock | 2338 | **119.92** | - | - | - |
| Enyas Iphone (icloud3) | Reported | **59m** | - | - | not armed | - | - | - | clock | 16246 | - | - | - | - |
| esp32 c3 mini - bett nachtlicht (esphome) | Reported | **2m** | - | - | not armed | - | - | - | clock | 2031 | - | - | - | - |
| esp32 c3 mini - goe22-controll (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| esp32 c3 mini - large Paludarium (esphome) | Muted (UNAV) | **30m** | - | - | not armed | - | - | - | clock | 5971 | - | - | - | - |
| esp32 c3 mini - picture light (esphome) | Reported | **3m** | - | - | not armed | - | - | - | clock | 681 | - | - | - | - |
| esp32 c3 mini - Treppenhaus (esphome) | Reported | **3m** | - | - | not armed | - | - | - | clock | 757 | - | - | - | - |
| esp32 c3 zero - epever (esphome) | Reported | **60s** | - | - | not armed | - | - | - | clock | 5941 | - | - | - | - |
| esp32 c6 zero - paludarium (esphome) | Reported | **3m** | - | - | not armed | - | - | - | clock | 883 | - | - | - | - |
| esp32 s3 zero - deye8k (esphome) | Reported | **3m** | - | - | not armed | - | - | - | clock | 2402 | **-70.98** | - | - | - |
| Esszimmer Licht (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 207 | **52.11** | - | - | - |
| Esszimmer Tür (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 163 | **69.95** | - | - | 100% |
| Everything Presence Lite f1c0d0 (esphome) | Reported | **2h** | - | - | not armed | - | - | - | clock | 2125 | - | - | - | - |
| EZ1-M (apsystems) | Reported | **23s** | - | - | not armed | - | - | - | clock | 93645 | - | - | - | - |
| False Christmas cactus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| False Shamrock (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Felicity LiFePO4 (esphome) | Reported | **2m** | - | - | not armed | - | - | - | clock | 18986 | - | - | - | 27.5% |
| Fenster Licht Hinten ZigBee (mqtt) | Reported | **17m** | - | - | not armed | - | - | - | clock | 2288 | **115.58** | - | - | - |
| Fenster Licht Keller (mqtt) | Reported | **26m** | - | - | not armed | - | - | - | clock | 691 | **84.6** | - | - | - |
| Fenster Licht Vorne ZigBee (mqtt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 7710 | **62.99** | - | - | - |
| Fernleaf philodendron (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Fernseher (mqtt) | Reported | **13m** | - | - | not armed | - | - | - | clock | 2804 | **45.19** | - | - | - |
| Field maple (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Fishbone Cactus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Flamingo Lily (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Friendship Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Frigate (frigate) | Reported | **11s** | - | - | not armed | - | - | - | clock | 111909 | - | - | - | - |
| Gang Bewegung (mqtt) | Reported | **47m** | - | - | not armed | - | - | - | clock | 1992 | **151.2** | - | - | 50% |
| Gang Bewegung Keller Tür (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 579 | **162.75** | - | - | 100% |
| Ganglicht ZigBee LED (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 245 | **132.09** | - | - | - |
| Gangsteckdose (mqtt) | Reported | **19m** | - | - | not armed | - | - | - | clock | 175 | **114.96** | - | - | - |
| Garage Door Controller (esphome) | Reported | **3m** | - | - | not armed | - | - | - | clock | 685 | - | - | - | - |
| Garagedoor ZigBee (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 59 | **175.12** | - | - | 60% |
| Garagentor (tasmota) | Reported | **61s** | - | - | not armed | - | - | - | clock | 5546 | **-73.02** | - | - | - |
| Gartenhaus Technik (mqtt) | Reported | **45m** | - | - | not armed | - | - | - | clock | 296 | **105.68** | - | - | - |
| Gartenhaus USB Switch Zigbee (mqtt) | Reported | **3h** | - | - | not armed | - | - | - | clock | 237 | **87.54** | - | - | - |
| Gefrierschrank (tasmota) | Reported | **63s** | - | - | not armed | - | - | - | clock | 7374 | **-62.48** | - | - | - |
| go-eCharger 252682 (goecharger_mqtt) | Reported | **10s** | - | - | not armed | - | - | - | clock | 2303004 | **-64.96** | - | - | - |
| go-eCharger 270862 (goecharger_mqtt) | Reported | **17s** | - | - | not armed | - | - | - | clock | 2380404 | **-74.53** | - | - | - |
| Golden Pothos (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Grandis (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| GW1100A (ecowitt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 27993 | - | - | - | - |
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
| Gästeklo Fenster (mqtt) | Reported | **5h** | - | - | not armed | - | - | - | clock | 40 | **148.42** | - | - | 100% |
| HA Percyta (ha_percyta) | Reported | **34s** | - | - | not armed | - | - | - | clock | 2692 | - | - | - | - |
| Heizraum Lüfter Abluft (mqtt) | Reported | **14m** | - | - | not armed | - | - | - | clock | 1985 | **88.89** | - | - | - |
| Heizraum Lüfter Zuluft (mqtt) | Reported | **7m** | - | - | not armed | - | - | - | clock | 2754 | **52.92** | - | - | - |
| Heizraum Wasser Sensor ZigBee (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 16 | **92.29** | - | - | 100% |
| Heizung (mqtt) | Reported | **10m** | - | - | not armed | - | - | - | clock | 4316 | **160.11** | - | - | - |
| Heizungsverteiler EG (mqtt) | Reported | **31s** | - | - | not armed | - | - | - | clock | 8418 | **114.24** | - | - | - |
| Heizungsverteiler OG (mqtt) | Reported | **51m** | - | - | not armed | - | - | - | clock | 333 | **88.6** | - | - | - |
| Herd CT Klemme Zigbee (mqtt) | Reported | **65s** | - | - | not armed | - | - | - | clock | 9923 | **23.38** | - | - | - |
| Hobbyraum kleines Fenster (mqtt) | Reported | **7h** | - | - | not armed | - | - | - | clock | 6 | **128** | - | - | 100% |
| Hobbyraum Technik (mqtt) | Reported | **22m** | - | - | not armed | - | - | - | clock | 954 | **112.07** | - | - | - |
| HomeAssistant (beszel_api) | Reported | **74s** | - | - | not armed | - | - | - | clock | 13330 | - | - | - | - |
| Hooker’s Pitcher Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Hoya (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Hoya fitchii (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| iCloud3 Integration (icloud3) | Reported | **44m** | - | - | not armed | - | - | - | clock | 502 | - | - | - | - |
| Internet & Server (tasmota) | Reported | **62s** | - | - | not armed | - | - | - | clock | 6322 | **-61** | - | - | - |
| Inverter (solarman) | Reported | **35s** | - | - | not armed | - | - | - | clock | 1569760 | - | - | - | 38% |
| Jewel alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Jewel alocasia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Kaffeemaschine Philips (tasmota) | Reported | **61s** | - | - | not armed | - | - | - | clock | 7555 | **-80.37** | - | - | - |
| Kaffeemaschine Solis (tasmota) | Reported | **62s** | - | - | not armed | - | - | - | clock | 8803 | **-60.09** | - | - | - |
| Kallax Plant Light Zigbee (mqtt) | Reported | **37m** | - | - | not armed | - | - | - | clock | 336 | **114.89** | - | - | - |
| Keller Tapo (frigate) | Reported | **30s** | - | - | not armed | - | - | - | clock | 24569 | - | - | - | - |
| Kinderbad (tuya) | Reported | **55m** | - | - | not armed | - | - | - | clock | 4574 | - | - | - | - |
| Kinderbad Fenster (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 36 | **10.03** | - | - | 100% |
| Kirkii Silver Blue (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Küche (tuya) | Reported | **16m** | - | - | not armed | - | - | - | clock | 5344 | - | - | - | - |
| Küche Wasser Sensor ZigBee (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 16 | **60.19** | - | - | 100% |
| Kühlschrank Draußen (tasmota) | Reported | **63s** | - | - | not armed | - | - | - | clock | 7383 | **-67.94** | - | - | - |
| Kühlschrank Drinnen (tasmota) | Reported | **5m** | - | - | not armed | - | - | - | clock | 9049 | **-82.22** | - | - | - |
| L10s Ultra Gen 3 (dreame_vacuum) | Reported | **9m** | - | - | not armed | - | - | - | clock | 386 | - | - | - | - |
| Laceleaf Japanese Maple (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Lacy Rabbit's Foot Fern (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| LED Strip Local (tuya_local) | Reported | **45s** | - | - | not armed | - | - | - | clock | 2544 | - | - | - | - |
| LENOVO Lenovo TB-J606F (esphome) | Reported | **2m** | - | - | not armed | - | - | - | clock | 5142 | - | - | - | 43% |
| Mesh_24EB (cudy_router) | Reported | **2m** | - | - | not armed | - | - | - | clock | 7980 | - | - | - | - |
| Mesh_69F2 (cudy_router) | Reported | **3m** | - | - | not armed | - | - | - | clock | 5004 | - | - | - | - |
| MG MG4 ELECTRIC LSJWH4097RN105299 (mqtt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 25 | - | - | - | 94.7% |
| Mikrowelle (mqtt) | Reported | **7m** | - | - | not armed | - | - | - | clock | 4768 | **117.95** | - | - | - |
| Mistletoe Cactus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Money Tree (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Monstera (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Moth orchid (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Mother-in-law’s tongue (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Musa Dwarf Cavendish (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Müllsteckdose (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 459 | **73.56** | - | - | - |
| Neoregelia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Nous Chair Sensor ZigBee (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 6 | **132** | - | - | 87% |
| O2 Router (mqtt) | Reported | **37s** | - | - | not armed | - | - | - | clock | 9796 | **244** | - | - | - |
| Oncidium Tiny Twinkle 'Fragrance Fantasy' (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Orangina (tuya_local) | Reported | **3m** | - | - | not armed | - | - | - | clock | 2608 | - | - | - | - |
| Parlor Palm (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Phalenopsis 'Dora Blue' (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Phalenopsis Biondora (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Phalenopsis Hornglin Vicky 'variegata' (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Phalenopsis Odorion (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Phalenopsis Schilleriana x sib 'Prince' (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Philodendron (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Philodendron (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Philodendron (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Philodendron billietiae (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Philodendron campii (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Philodendron gigas (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Philodendron plowmanii (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Philodendron Subhastatum (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Pink Quill (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Pink Vanda (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Pitcher Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Pitcher Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Plant Tent (mqtt) | Reported | **10m** | - | - | not armed | - | - | - | clock | 3045 | **112.21** | - | - | - |
| Plant Tent Fan (mqtt) | Reported | **47m** | - | - | not armed | - | - | - | clock | 303 | **112.48** | - | - | - |
| Polka Dot Begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Polka dot begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Polka Dot Begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Ponytail Palm (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Pool Pumpe (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pool Temperature ZigBee (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 65 | **91.7** | - | - | 36% |
| Poolregenwasserpumpe (tuya_local) | Reported | **56s** | - | - | not armed | - | - | - | clock | 7812 | - | - | - | - |
| Porcelain Flower (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Rain Sun Flower (mqtt) | Reported | **5h** | - | - | not armed | - | - | - | clock | 2903 | **119.25** | - | - | 90% |
| RaspberryPi (beszel_api) | Reported | **74s** | - | - | not armed | - | - | - | clock | 10664 | - | - | - | - |
| Raven ZZ (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Red Bristle Philodendron (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Regal_Planzen (mqtt) | Reported | **40m** | - | - | not armed | - | - | - | clock | 5499 | - | - | - | - |
| Regenwasserpumpe (tasmota) | Reported | **62s** | - | - | not armed | - | - | - | clock | 10953 | **-59.91** | - | - | - |
| Renault Zoe (renault) | Reported | **12m** | - | - | not armed | - | - | - | clock | 1485 | - | - | - | 74% |
| Rex Begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Rice cactus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| rp2040-paludarium (esphome) | Muted (UNAV) | **2m** | - | - | not armed | - | - | - | clock | 1357 | - | - | - | - |
| Rubber Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Rubber Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Rubber Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| S3 Zero - Kallax Licht (esphome) | Reported | **3m** | - | - | not armed | - | - | - | clock | 698 | - | - | - | - |
| s3-zero-lichtschranke (esphome) | Reported | **2m** | - | - | not armed | - | - | - | clock | 980 | - | - | - | - |
| Sago Palm (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Samurai dwarf (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Samurai dwarf (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Satin Pothos (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Sauger (tasmota) | Reported | **62s** | - | - | not armed | - | - | - | clock | 19999 | **-71.98** | - | - | - |
| scb (kostal_plenticore) | Reported | **14s** | - | - | not armed | - | - | - | clock | 111958 | - | - | - | - |
| Schlafzimmer Fenster (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 25 | **88.18** | - | - | 81% |
| Schlafzimmer Treppenbeleuchtung ZigBee (mqtt) | Reported | **19m** | - | - | not armed | - | - | - | clock | 1981 | **44.47** | - | - | - |
| Schreibtisch Links (mqtt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 8953 | **54.83** | - | - | - |
| Schreibtisch Links Power Strip (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 255 | **95.78** | - | - | - |
| Schreibtisch Rechts (mqtt) | Reported | **2m** | - | - | not armed | - | - | - | clock | 8212 | **40.01** | - | - | - |
| Schreibtisch Rechts Power Strip (mqtt) | Reported | **45m** | - | - | not armed | - | - | - | clock | 345 | **37.29** | - | - | - |
| Scindapsus (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Sensation peace lily (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Server Plug (mqtt) | Reported | **20m** | - | - | not armed | - | - | - | clock | 1266 | **240** | - | - | - |
| Shawn (sunseeker) | Reported | **8h** | - | - | not armed | - | - | - | clock | 150 | - | - | - | 92% |
| Silver Squill (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Silver Squill (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Smart Meter (mqtt) | Reported | **11s** | - | - | not armed | - | - | - | clock | 16001 | - | - | - | - |
| Smart Tank 7000 series (hp_printer) | Muted (UNAV) | **70s** | - | - | not armed | - | - | - | clock | 11780 | - | - | - | - |
| Smart Valve controller (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Snake plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Snake plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Snake plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Snake Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Snake plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Snake plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Solar Forecast Energy AI (solar_forecast_eai) | Reported | **31s** | - | - | not armed | - | - | - | clock | 146848 | - | - | - | - |
| Solar Forecast GPM (grid_price_monitor) | Reported | **5m** | - | - | not armed | - | - | - | clock | 3499 | - | - | - | - |
| Solar Forecast ML (solar_forecast_ml) | Reported | **31s** | - | - | not armed | - | - | - | clock | 40164 | - | - | - | - |
| Solar Forecast STATS (sfml_stats) | Reported | **19s** | - | - | not armed | - | - | - | clock | 17891 | - | - | - | - |
| Solar To Home Dynamic Energy Cost (dynamic_energy_cost) | Reported | **1h** | - | - | not armed | - | - | - | clock | 15170 | - | - | - | - |
| Soundmaster NR850 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Spider Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Spider Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Spülmaschine (ha_washdata) | Reported | **30s** | - | - | not armed | - | - | - | clock | 66575 | - | - | - | - |
| Spülmaschine (tasmota) | Reported | **3m** | - | - | not armed | - | - | - | clock | 39940 | **-61** | - | - | - |
| Staghorn Fern (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Staghorn Fern (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Staghorn Fern (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Stephans Iphone (icloud3) | Reported | **53m** | - | - | not armed | - | - | - | clock | 7321 | - | - | - | - |
| Strimmer (esphome) | Reported | **32m** | - | - | not armed | - | - | - | clock | 1097 | - | - | - | - |
| String of Hearts (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| String of Pearls (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Striped Begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Striped Begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Sun Changing begonia (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Sunlight Intensity (sunlight_intensity) | Reported | **9m** | - | - | not armed | - | - | - | clock | 1064 | - | - | - | - |
| T&H Bad ZigBee (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 220 | **89.02** | - | - | 100% |
| T&H Duncan Zigbee (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 169 | **55.51** | - | - | 100% |
| T&H Garage Gefrierschrank ZigBee (mqtt) | Reported | **15m** | - | - | not armed | - | - | - | clock | 253 | - | - | - | 100% |
| T&H Garage ZigBee (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 73 | **173.35** | - | - | 38% |
| T&H Gefrierschrank Keller ZigBee (mqtt) | Reported | **55m** | - | - | not armed | - | - | - | clock | 134 | **82.13** | - | - | 100% |
| T&H Gästeklo Zigbee (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 132 | **240** | - | - | 100% |
| T&H Hobbyraum ZigBee (mqtt) | Reported | **5h** | - | - | not armed | - | - | - | clock | 64 | **113.67** | - | - | 100% |
| T&H Kinderbad Zigbee (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 166 | **69.32** | - | - | 100% |
| T&H Kostal Zigbee (mqtt) | Reported | **30m** | - | - | not armed | - | - | - | clock | 145 | **240** | - | - | 100% |
| T&H Kühlschrank Draußen ZigBee (mqtt) | Reported | **43m** | - | - | not armed | - | - | - | clock | 160 | **72.17** | - | - | 43.5% |
| T&H Kühlschrank Drinnen ZigBee (mqtt) | Reported | **45m** | - | - | not armed | - | - | - | clock | 142 | **51.94** | - | - | 86.5% |
| T&H Kühlschrank Keller ZigBee (mqtt) | Reported | **28m** | - | - | not armed | - | - | - | clock | 367 | **85.65** | - | - | 100% |
| T&H Terra LO (mqtt) | Reported | **30m** | - | - | not armed | - | - | - | clock | 205 | **125.66** | - | - | 100% |
| T&H Terra LU (mqtt) | Reported | **30m** | - | - | not armed | - | - | - | clock | 155 | **120.08** | - | - | 100% |
| T&H Terra RO (mqtt) | Reported | **30m** | - | - | not armed | - | - | - | clock | 167 | **120.99** | - | - | 100% |
| T&H Terra RU (mqtt) | Reported | **30m** | - | - | not armed | - | - | - | clock | 154 | **128** | - | - | 100% |
| T&H Waschküche ZigBee (mqtt) | Reported | **1h** | - | - | not armed | - | - | - | clock | 143 | **11.98** | - | - | 100% |
| T&H Weinkeller ZigBee (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 48 | **160.57** | - | - | 56% |
| Tavascan (tibber) | Reported | **3m** | - | - | not armed | - | - | - | clock | 6655 | - | - | - | 79% |
| Terrarium Controller (mqtt) | Reported | **40m** | - | - | not armed | - | - | - | clock | 529 | **34.91** | - | - | - |
| Terrasse Tapo (frigate) | Reported | **16s** | - | - | not armed | - | - | - | clock | 24595 | - | - | - | - |
| Tibber Pulse+Bridge (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Tibber Pulse+Bridge \[local push\] (tibber_local) | Muted (BAT) | **42s** | - | - | not armed | - | - | - | clock | 475263 | - | - | - | **0%** |
| Treppe LED Lichterkette Zigbee (mqtt) | Reported | **8m** | - | - | not armed | - | - | - | clock | 1961 | **192.01** | - | - | - |
| Treppenhaus (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 1234 | **88.2** | - | - | 100% |
| Trockner & Waschmaschine Button (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 13 | **164.05** | - | - | 100% |
| Trockner (ha_washdata) | Reported | **18s** | - | - | not armed | - | - | - | clock | 40025 | - | - | - | - |
| Trockner (tasmota) | Reported | **18s** | - | - | not armed | - | - | - | clock | 26667 | **-57.84** | - | - | - |
| Ugreen Nas (beszel_api) | Reported | **74s** | - | - | not armed | - | - | - | clock | 25327 | - | - | - | - |
| Umbrella Tree (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Ups0 (nut) | Reported | **12m** | - | - | not armed | - | - | - | clock | 6573 | - | - | - | 100% |
| US2000 (nut) | Reported | **56m** | - | - | not armed | - | - | - | clock | 284 | - | - | - | 100% |
| Vanilla Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Vanilla Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Variegated Giant Pothos (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Variegated ivy (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Variegated lance leaf pothos (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Variegated Peace Lily (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Velux WLR 160 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Velvet Cardboard Anthurium (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Velvet Leaf Philodendron (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Waschküche Fenster (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 16 | **160.1** | - | - | 100% |
| Waschmaschine (ha_washdata) | Reported | **19s** | - | - | not armed | - | - | - | clock | 45367 | - | - | - | - |
| Waschmaschine (tasmota) | Reported | **21s** | - | - | not armed | - | - | - | clock | 26677 | **-59** | - | - | - |
| Watermeter (homewizard) | Reported | **44s** | - | - | not armed | - | - | - | clock | 31946 | - | - | - | - |
| Weeping Fig (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Weihnachtsbaum ZigBee (mqtt) | Reported | **11m** | - | - | not armed | - | - | - | clock | 1068 | **66.28** | - | - | - |
| Whale fin snake plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| White IR Sender (mqtt) | Reported | **8h** | - | - | not armed | - | - | - | clock | 11 | **132** | - | - | 54% |
| Wintergarten Plant Light (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Wintergarten Tür (mqtt) | Reported | **2h** | - | - | not armed | - | - | - | clock | 94 | **53.76** | - | - | 100% |
| Wohnzimmer (tuya) | Reported | **18m** | - | - | not armed | - | - | - | clock | 7886 | - | - | - | - |
| Wohnzimmer Pflanzenlampe (mqtt) | Reported | **16m** | - | - | not armed | - | - | - | clock | 814 | **64.12** | - | - | - |
| ZbDongel M21 Router Garage (mqtt) | Reported | **4h** | - | - | not armed | - | - | - | clock | 37 | **171.14** | - | - | - |
| ZbDongel M21 Router Gartenhaus (mqtt) | Reported | **3h** | - | - | not armed | - | - | - | clock | 59 | **93.96** | - | - | - |
| Zirkulationspumpe ZigBee (mqtt) | Reported | **9m** | - | - | not armed | - | - | - | clock | 1667 | **48.55** | - | - | - |
| Zz Plant (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Zz Zenzi (planta) | Reported | **9m** | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |

348 watched devices.
