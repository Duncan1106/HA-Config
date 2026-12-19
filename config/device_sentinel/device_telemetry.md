# Device Sentinel v0.31.12 Learned Statistics

Written 19 December 2026 at 08:51 (setup)

How to read this file: [The Diagnostic Reports](https://github.com/TheThinkingHome/device_sentinel/wiki/The-Diagnostic-Reports) on the Device Sentinel wiki.

All series read newest first. SIGNAL is each device's daily low, its time-weighted 5th percentile, over the last 30 days. A bad day, one whose low fell below that day's bad-day line, is ~~struck~~; the lowest day is **bold**; a rail-only day shows as a dash. ITS NORMAL and BAD-DAY LINE are today's, the figures the dashboard shows on the device's page: a link is weak on a day its low falls below the bad-day line. A warning sign at the front of the cell marks a device that spoke for three days and said nothing but the rail fill value: a stuck reading that shows as perfect signal and is the opposite, a near-certain fault worth a power cycle or a re-bind. BAT LEVEL is the daily battery level, with any reading at or below the low threshold **bold**. excl means signal-muted: still recorded, not judged.

STATUS is Reported (judged for everything) or Muted with the reason in parentheses: GLB global (all judgment off), BAT battery, SIG signal, FRZ freeze, UNAV unavailable. GLB shows alone; the section reasons combine, Muted (BAT, FRZ). A muted device keeps recording; muting suppresses judgment, not observation.

Rule: a device's freeze window is the shorter of two rhythms, plus the grace margin. TRIMMED is the **Trimmed Maximum**: of the last 14 days' longest gaps, the top 1 are ~~set aside~~ and the longest of the rest is the rhythm. k=1 once a device has 7 daily maxima; below that nothing is trimmed and the window basis is the plain maximum (too few samples to tell an outlier from the rhythm).

LOG-NORMAL is the **Log-Normal Percentile**: from a device's 28th day, over up to its last 42, it works on the logarithm of each day's longest gap, sets aside every day more than 2.5 spreads above or below the mean, again until none is, and takes the mean of the rest plus 1.2816 spreads, the 90th-percentile day; the spread never reads below 0.15. A firmware update, a battery change or a re-pair starts its days again. RULE IN USE names the shorter, with the days it read; WINDOW is the wait judgment uses. DAYS READ / SET ASIDE and TYPICAL / SPREAD are the Log-Normal Percentile's working: TYPICAL is the device's usual longest gap and SPREAD how far its days scatter around it, as a share.

Tunables: grace 300 s, storm 15 devices/2 s (exempt at 10/h), taint debounce 10 min + 10% of window, arming floor 7 days, judge on 14 days, keep 180 days.

## Devices With a Fault (1)

As of 19 December 2026 at 08:51. Every device with a fault, grouped by family. A duration is how long the fault had lasted when this was written. The tag is the problem list state: open, acknowledged (silenced from notifications, still shown here), or removed from the list by hand while the fault persists.

### Battery

- **Tibber Pulse+Bridge \[local push\]** (0%) for 7h [○ open]

## Learned Statistics

| DEVICE (INTEGRATION) | STATUS | GAPS (K=1) | TRIMMED | LOG-NORMAL | RULE IN USE | WINDOW | DAYS READ / SET ASIDE | TYPICAL / SPREAD | CLOCK | EVENTS | SIGNAL | ITS NORMAL | BAD-DAY LINE | BAT LEVEL (floors alkaline 10% / lithium 20% / rechargeable 20%) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| AC Din Rail Switch (tuya_local) | Reported | - | - | - | not armed | - | - | - | clock | 1640 | - | - | - | - |
| Aeotec Repeater 2 (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 11 | - | - | - | - |
| Alii Fig (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Alocasia boyceana (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Alocasia Dragons Breath (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Alocasia scalprum (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Aloe Vera (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Aloe Vera (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Amazonian Zebra Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Angel wings (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Angel wings (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Ankleidezimmer Pflanzenlampe (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 457 | - | - | - | - |
| Aqara Vibration & Gilt Sensor (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 43 | - | - | - | 50% |
| Arrowhead plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Arrowhead plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Autos Tapo (frigate) | Reported | - | - | - | not armed | - | - | - | clock | 7886 | - | - | - | - |
| Backofen (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 8398 | - | - | - | - |
| Bad (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 738 | - | - | - | - |
| Bad Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 9 | - | - | - | 100% |
| Bad Nachtlicht (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 163 | - | - | - | - |
| Bad Spiegellicht (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 525 | - | - | - | - |
| Battery 1 (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 14596 | - | - | - | 80% |
| Battery 2 (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 14560 | - | - | - | 76% |
| Battery Charge From Solar Dynamic Energy Cost (dynamic_energy_cost) | Reported | - | - | - | not armed | - | - | - | clock | 14 | - | - | - | - |
| Batwing Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Beetle Peperomia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Begonia Sinbad (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Bett Plug Left (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 2225 | - | - | - | - |
| Bett Plug Right (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 2141 | - | - | - | - |
| Bett Strip (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 367 | - | - | - | - |
| Birdseye (frigate) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| BKw (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 5150 | - | - | - | - |
| Blue Oil Fern (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Blue Star Fern (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Blue Vanda (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Boiler (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 137 | - | - | - | 91% |
| BookStack: Homeassistant Sync (bookstack_sync) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Brassidium orchid (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Button ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 4 | - | - | - | 100% |
| Canna lily (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Chinese Evergreen (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Chinese Hibiscus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Chinese Money Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Claret Hoya (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Coleus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Coleus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Coleus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Coleus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Corn Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Croton (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Cryptanthus Bivittatus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Cryptanthus Zonatus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| CUPRA Tavascan (ELECTRIC_VEHICLES) (octopus_germany) | Reported | - | - | - | not armed | - | - | - | clock | 310 | - | - | - | 98% |
| Cupra Tavascan (vag_connect) | Reported | - | - | - | not armed | - | - | - | seen | 125 | - | - | - | 98% |
| D9 Max Gen 2 (dreame_vacuum) | Reported | - | - | - | not armed | - | - | - | clock | 390 | - | - | - | - |
| Dachfenster Wintergarten Links (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 1 | - | - | - | 100% |
| Dachfenster Wintergarten Rechts (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 4 | - | - | - | 100% |
| Dendrobium (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Dendrobium Berry Oda (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Desk Paludarium Links (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 63 | - | - | - | - |
| Desk Paludarium Turm Links (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 29 | - | - | - | - |
| Desk Paludarium Turm Rechts (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 33 | - | - | - | - |
| Dieffenbachia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Dieffenbachia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Dieffenbachia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Ding Dong Tapo (frigate) | Reported | - | - | - | not armed | - | - | - | clock | 7808 | - | - | - | - |
| Doritaenopsis orchid (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Dove Orchid (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Dracaena pinguicula (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Duncan (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 942 | - | - | - | - |
| Duncan Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 4 | - | - | - | 98% |
| Duncan Lichtschalter (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 658 | - | - | - | - |
| Dunstabzugshaube (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 2727 | - | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Elephant ear (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Elephant ear (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Elephant ear (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Emerald Gem Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| EMQX Broker (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 2554 | - | - | - | - |
| Enya Schreibtisch (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 574 | - | - | - | - |
| Enyas Iphone (icloud3) | Reported | - | - | - | not armed | - | - | - | clock | 1058 | - | - | - | - |
| esp32 c3 mini - bett nachtlicht (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 1468 | - | - | - | - |
| esp32 c3 mini - goe22-controll (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| esp32 c3 mini - large Paludarium (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 660 | - | - | - | - |
| esp32 c3 mini - picture light (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 216 | - | - | - | - |
| esp32 c3 mini - Treppenhaus (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 217 | - | - | - | - |
| esp32 c3 zero - epever (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 2136 | - | - | - | - |
| esp32 c6 zero - paludarium (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 271 | - | - | - | - |
| esp32 s3 zero - deye8k (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 690 | - | - | - | - |
| Esszimmer Licht (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 36 | - | - | - | - |
| Esszimmer Tür (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 18 | - | - | - | 75% |
| Everything Presence Lite f1c0d0 (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 734 | - | - | - | - |
| EZ1-M (apsystems) | Reported | - | - | - | not armed | - | - | - | clock | 30210 | - | - | - | - |
| False Christmas cactus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| False Shamrock (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Felicity LiFePO4 (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 4970 | - | - | - | 78% |
| Fenster Licht Hinten ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 561 | - | - | - | - |
| Fenster Licht Keller (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 154 | - | - | - | - |
| Fenster Licht Vorne ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 2441 | - | - | - | - |
| Fernleaf philodendron (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Fernseher (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 630 | - | - | - | - |
| Field maple (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Fishbone Cactus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Flamingo Lily (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Friendship Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Frigate (frigate) | Reported | - | - | - | not armed | - | - | - | clock | 35700 | - | - | - | - |
| Gang Bewegung (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 189 | - | - | - | 50% |
| Gang Bewegung Keller Tür (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 32 | - | - | - | 100% |
| Ganglicht ZigBee LED (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 77 | - | - | - | - |
| Gangsteckdose (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 66 | - | - | - | - |
| Garage Door Controller (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 227 | - | - | - | - |
| Garagedoor ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 20 | - | - | - | 60.5% |
| Garagentor (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 1795 | - | - | - | - |
| Gartenhaus Technik (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 66 | - | - | - | - |
| Gartenhaus USB Switch Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 51 | - | - | - | - |
| Gefrierschrank (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 2335 | - | - | - | - |
| go-eCharger 252682 (goecharger_mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 740509 | - | - | - | - |
| go-eCharger 270862 (goecharger_mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 754079 | - | - | - | - |
| Golden Pothos (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Grandis (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| GW1100A (ecowitt) | Reported | - | - | - | not armed | - | - | - | clock | 8925 | - | - | - | - |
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
| Gästeklo Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 3 | - | - | - | 100% |
| HA Percyta (ha_percyta) | Reported | - | - | - | not armed | - | - | - | clock | 850 | - | - | - | - |
| Heizraum Lüfter Abluft (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 566 | - | - | - | - |
| Heizraum Lüfter Zuluft (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 777 | - | - | - | - |
| Heizraum Wasser Sensor ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 5 | - | - | - | 100% |
| Heizung (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 1397 | - | - | - | - |
| Heizungsverteiler EG (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 2600 | - | - | - | - |
| Heizungsverteiler OG (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 120 | - | - | - | - |
| Herd CT Klemme Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 3053 | - | - | - | - |
| Hobbyraum kleines Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 1 | - | - | - | 100% |
| Hobbyraum Technik (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 210 | - | - | - | - |
| HomeAssistant (beszel_api) | Reported | - | - | - | not armed | - | - | - | clock | 4250 | - | - | - | - |
| Hooker’s Pitcher Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Hoya (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Hoya fitchii (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| iCloud3 Integration (icloud3) | Reported | - | - | - | not armed | - | - | - | clock | 218 | - | - | - | - |
| Internet & Server (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 2052 | - | - | - | - |
| Inverter (solarman) | Reported | - | - | - | not armed | - | - | - | clock | 485801 | - | - | - | 86% |
| Jewel alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Jewel alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Kaffeemaschine Philips (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 1901 | - | - | - | - |
| Kaffeemaschine Solis (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 2146 | - | - | - | - |
| Kallax Plant Light Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 56 | - | - | - | - |
| Keller Tapo (frigate) | Reported | - | - | - | not armed | - | - | - | clock | 7749 | - | - | - | - |
| Kinderbad (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 1126 | - | - | - | - |
| Kinderbad Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 4 | - | - | - | 100% |
| Kirkii Silver Blue (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Küche (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 1812 | - | - | - | - |
| Küche Wasser Sensor ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 5 | - | - | - | 100% |
| Kühlschrank Draußen (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 2326 | - | - | - | - |
| Kühlschrank Drinnen (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 2699 | - | - | - | - |
| L10s Ultra Gen 3 (dreame_vacuum) | Reported | - | - | - | not armed | - | - | - | clock | 173 | - | - | - | - |
| Laceleaf Japanese Maple (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Lacy Rabbit's Foot Fern (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| LED Strip Local (tuya_local) | Reported | - | - | - | not armed | - | - | - | clock | 811 | - | - | - | - |
| LENOVO Lenovo TB-J606F (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 1207 | - | - | - | 43% |
| Mesh_24EB (cudy_router) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Mesh_69F2 (cudy_router) | Reported | - | - | - | not armed | - | - | - | clock | 1596 | - | - | - | - |
| MG MG4 ELECTRIC LSJWH4097RN105299 (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 25 | - | - | - | 94.7% |
| Mikrowelle (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 899 | - | - | - | - |
| Mistletoe Cactus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Money Tree (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Monstera (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Moth orchid (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Mother-in-law’s tongue (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Musa Dwarf Cavendish (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Müllsteckdose (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Neoregelia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Nous Chair Sensor ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 87% |
| O2 Router (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 3396 | - | - | - | - |
| Oncidium Tiny Twinkle 'Fragrance Fantasy' (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Orangina (tuya_local) | Reported | - | - | - | not armed | - | - | - | clock | 812 | - | - | - | - |
| Parlor Palm (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Phalenopsis 'Dora Blue' (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Phalenopsis Biondora (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Phalenopsis Hornglin Vicky 'variegata' (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Phalenopsis Odorion (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Phalenopsis Schilleriana x sib 'Prince' (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Philodendron (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Philodendron (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Philodendron (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Philodendron billietiae (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Philodendron campii (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Philodendron gigas (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Philodendron plowmanii (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Philodendron Subhastatum (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Pink Quill (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Pink Vanda (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Pitcher Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Pitcher Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Plant Tent (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 694 | - | - | - | - |
| Plant Tent Fan (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 52 | - | - | - | - |
| Polka Dot Begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Polka dot begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Polka Dot Begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Ponytail Palm (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Pool Pumpe (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pool Temperature ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 17 | - | - | - | 36% |
| Poolregenwasserpumpe (tuya_local) | Reported | - | - | - | not armed | - | - | - | clock | 2490 | - | - | - | - |
| Porcelain Flower (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Rain Sun Flower (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 300 | - | - | - | 90% |
| RaspberryPi (beszel_api) | Reported | - | - | - | not armed | - | - | - | clock | 3400 | - | - | - | - |
| Raven ZZ (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Red Bristle Philodendron (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Regal_Planzen (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 909 | - | - | - | - |
| Regenwasserpumpe (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 2878 | - | - | - | - |
| Renault Zoe (renault) | Reported | - | - | - | not armed | - | - | - | clock | 482 | - | - | - | 76% |
| Rex Begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Rice cactus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| rp2040-paludarium (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 266 | - | - | - | - |
| Rubber Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Rubber Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Rubber Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| S3 Zero - Kallax Licht (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 216 | - | - | - | - |
| s3-zero-lichtschranke (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 303 | - | - | - | - |
| Sago Palm (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Samurai dwarf (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Samurai dwarf (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Satin Pothos (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Sauger (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 4675 | - | - | - | - |
| scb (kostal_plenticore) | Reported | - | - | - | not armed | - | - | - | clock | 35714 | - | - | - | - |
| Schlafzimmer Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 8 | - | - | - | 81% |
| Schlafzimmer Treppenbeleuchtung ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 816 | - | - | - | - |
| Schreibtisch Links (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 2277 | - | - | - | - |
| Schreibtisch Links Power Strip (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 30 | - | - | - | - |
| Schreibtisch Rechts (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 2193 | - | - | - | - |
| Schreibtisch Rechts Power Strip (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 73 | - | - | - | - |
| Scindapsus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Sensation peace lily (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Server Plug (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 374 | - | - | - | - |
| Shawn (sunseeker) | Reported | - | - | - | not armed | - | - | - | clock | 45 | - | - | - | 92% |
| Silver Squill (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Silver Squill (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Smart Meter (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 5103 | - | - | - | - |
| Smart Tank 7000 series (hp_printer) | Reported | - | - | - | not armed | - | - | - | clock | 420 | - | - | - | - |
| Smart Valve controller (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Snake plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Snake plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Snake plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Snake Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Snake plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Snake plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Solar Forecast Energy AI (solar_forecast_eai) | Reported | - | - | - | not armed | - | - | - | clock | 46898 | - | - | - | - |
| Solar Forecast GPM (grid_price_monitor) | Reported | - | - | - | not armed | - | - | - | clock | 1105 | - | - | - | - |
| Solar Forecast ML (solar_forecast_ml) | Reported | - | - | - | not armed | - | - | - | clock | 7495 | - | - | - | - |
| Solar Forecast STATS (sfml_stats) | Reported | - | - | - | not armed | - | - | - | clock | 5700 | - | - | - | - |
| Solar To Home Dynamic Energy Cost (dynamic_energy_cost) | Reported | - | - | - | not armed | - | - | - | clock | 87 | - | - | - | - |
| Soundmaster NR850 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Spider Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Spider Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Spülmaschine (ha_washdata) | Reported | - | - | - | not armed | - | - | - | clock | 21145 | - | - | - | - |
| Spülmaschine (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 12693 | - | - | - | - |
| Staghorn Fern (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Staghorn Fern (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Staghorn Fern (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Stephans Iphone (icloud3) | Reported | - | - | - | not armed | - | - | - | clock | 1706 | - | - | - | - |
| Strimmer (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 109 | - | - | - | - |
| String of Hearts (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| String of Pearls (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Striped Begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Striped Begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Sun Changing begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Sunlight Intensity (sunlight_intensity) | Reported | - | - | - | not armed | - | - | - | clock | 340 | - | - | - | - |
| T&H Bad ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 77 | - | - | - | 100% |
| T&H Duncan Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 57 | - | - | - | 100% |
| T&H Garage Gefrierschrank ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 77 | - | - | - | 100% |
| T&H Garage ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 18 | - | - | - | 38% |
| T&H Gefrierschrank Keller ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 39 | - | - | - | 100% |
| T&H Gästeklo Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 7 | - | - | - | 100% |
| T&H Hobbyraum ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 10 | - | - | - | 100% |
| T&H Kinderbad Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 45 | - | - | - | 100% |
| T&H Kostal Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 31 | - | - | - | 100% |
| T&H Kühlschrank Draußen ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 51 | - | - | - | 44% |
| T&H Kühlschrank Drinnen ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 34 | - | - | - | 86% |
| T&H Kühlschrank Keller ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 93 | - | - | - | 100% |
| T&H Terra LO (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 43 | - | - | - | 100% |
| T&H Terra LU (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 43 | - | - | - | 100% |
| T&H Terra RO (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 43 | - | - | - | 100% |
| T&H Terra RU (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 48 | - | - | - | 100% |
| T&H Waschküche ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 40 | - | - | - | 100% |
| T&H Weinkeller ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 12 | - | - | - | 56% |
| Tavascan (tibber) | Reported | - | - | - | not armed | - | - | - | clock | 2115 | - | - | - | 98% |
| Terrarium Controller (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 106 | - | - | - | - |
| Terrasse Tapo (frigate) | Reported | - | - | - | not armed | - | - | - | clock | 7796 | - | - | - | - |
| Tibber Pulse+Bridge (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Tibber Pulse+Bridge \[local push\] (tibber_local) | Reported | - | - | - | not armed | - | - | - | clock | 150705 | - | - | - | **0%** |
| Treppe LED Lichterkette Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 725 | - | - | - | - |
| Treppenhaus (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 229 | - | - | - | 100% |
| Trockner & Waschmaschine Button (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 3 | - | - | - | 100% |
| Trockner (ha_washdata) | Reported | - | - | - | not armed | - | - | - | clock | 12757 | - | - | - | - |
| Trockner (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 8500 | - | - | - | - |
| Ugreen Nas (beszel_api) | Reported | - | - | - | not armed | - | - | - | clock | 8075 | - | - | - | - |
| Umbrella Tree (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Ups0 (nut) | Reported | - | - | - | not armed | - | - | - | clock | 2128 | - | - | - | 100% |
| US2000 (nut) | Reported | - | - | - | not armed | - | - | - | clock | 112 | - | - | - | 100% |
| Vanilla Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Vanilla Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Variegated Giant Pothos (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Variegated ivy (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Variegated lance leaf pothos (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Variegated Peace Lily (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Velux WLR 160 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Velvet Cardboard Anthurium (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Velvet Leaf Philodendron (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Waschküche Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 4 | - | - | - | 100% |
| Waschmaschine (ha_washdata) | Reported | - | - | - | not armed | - | - | - | clock | 14465 | - | - | - | - |
| Waschmaschine (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 8505 | - | - | - | - |
| Watermeter (homewizard) | Reported | - | - | - | not armed | - | - | - | clock | 10180 | - | - | - | - |
| Weeping Fig (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Weihnachtsbaum ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Whale fin snake plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| White IR Sender (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 6 | - | - | - | 54% |
| Wintergarten Plant Light (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Wintergarten Tür (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 14 | - | - | - | 100% |
| Wohnzimmer (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 2011 | - | - | - | - |
| Wohnzimmer Pflanzenlampe (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 179 | - | - | - | - |
| ZbDongel M21 Router Garage (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 12 | - | - | - | - |
| ZbDongel M21 Router Gartenhaus (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 15 | - | - | - | - |
| Zirkulationspumpe ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 466 | - | - | - | - |
| Zz Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |
| Zz Zenzi (planta) | Reported | - | - | - | not armed | - | - | - | clock | 85 | - | - | - | - |

348 watched devices.
