# Device Sentinel v0.31.12 Learned Statistics

Written 19 December 2026 at 08:00 (daily brief)

How to read this file: [The Diagnostic Reports](https://github.com/TheThinkingHome/device_sentinel/wiki/The-Diagnostic-Reports) on the Device Sentinel wiki.

All series read newest first. SIGNAL is each device's daily low, its time-weighted 5th percentile, over the last 30 days. A bad day, one whose low fell below that day's bad-day line, is ~~struck~~; the lowest day is **bold**; a rail-only day shows as a dash. ITS NORMAL and BAD-DAY LINE are today's, the figures the dashboard shows on the device's page: a link is weak on a day its low falls below the bad-day line. A warning sign at the front of the cell marks a device that spoke for three days and said nothing but the rail fill value: a stuck reading that shows as perfect signal and is the opposite, a near-certain fault worth a power cycle or a re-bind. BAT LEVEL is the daily battery level, with any reading at or below the low threshold **bold**. excl means signal-muted: still recorded, not judged.

STATUS is Reported (judged for everything) or Muted with the reason in parentheses: GLB global (all judgment off), BAT battery, SIG signal, FRZ freeze, UNAV unavailable. GLB shows alone; the section reasons combine, Muted (BAT, FRZ). A muted device keeps recording; muting suppresses judgment, not observation.

Rule: a device's freeze window is the shorter of two rhythms, plus the grace margin. TRIMMED is the **Trimmed Maximum**: of the last 14 days' longest gaps, the top 1 are ~~set aside~~ and the longest of the rest is the rhythm. k=1 once a device has 7 daily maxima; below that nothing is trimmed and the window basis is the plain maximum (too few samples to tell an outlier from the rhythm).

LOG-NORMAL is the **Log-Normal Percentile**: from a device's 28th day, over up to its last 42, it works on the logarithm of each day's longest gap, sets aside every day more than 2.5 spreads above or below the mean, again until none is, and takes the mean of the rest plus 1.2816 spreads, the 90th-percentile day; the spread never reads below 0.15. A firmware update, a battery change or a re-pair starts its days again. RULE IN USE names the shorter, with the days it read; WINDOW is the wait judgment uses. DAYS READ / SET ASIDE and TYPICAL / SPREAD are the Log-Normal Percentile's working: TYPICAL is the device's usual longest gap and SPREAD how far its days scatter around it, as a share.

Tunables: grace 300 s, storm 15 devices/2 s (exempt at 10/h), taint debounce 10 min + 10% of window, arming floor 7 days, judge on 14 days, keep 180 days.

## Devices With a Fault (1)

As of 19 December 2026 at 08:00. Every device with a fault, grouped by family. A duration is how long the fault had lasted when this was written. The tag is the problem list state: open, acknowledged (silenced from notifications, still shown here), or removed from the list by hand while the fault persists.

### Battery

- **Tibber Pulse+Bridge \[local push\]** (0%) for 6h [○ open]

## Learned Statistics

| DEVICE (INTEGRATION) | STATUS | GAPS (K=1) | TRIMMED | LOG-NORMAL | RULE IN USE | WINDOW | DAYS READ / SET ASIDE | TYPICAL / SPREAD | CLOCK | EVENTS | SIGNAL | ITS NORMAL | BAD-DAY LINE | BAT LEVEL (floors alkaline 10% / lithium 20% / rechargeable 20%) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| AC Din Rail Switch (tuya_local) | Reported | - | - | - | not armed | - | - | - | clock | 1446 | - | - | - | - |
| Aeotec Repeater 2 (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 4 | - | - | - | - |
| Alii Fig (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Alocasia boyceana (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Alocasia Dragons Breath (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Alocasia scalprum (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Aloe Vera (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Aloe Vera (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Amazonian Zebra Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Angel wings (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Angel wings (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Ankleidezimmer Pflanzenlampe (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 348 | - | - | - | - |
| Aqara Vibration & Gilt Sensor (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 41 | - | - | - | 50% |
| Arrowhead plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Arrowhead plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Autos Tapo (frigate) | Reported | - | - | - | not armed | - | - | - | clock | 6922 | - | - | - | - |
| Backofen (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 7388 | - | - | - | - |
| Bad (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 486 | - | - | - | - |
| Bad Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 5 | - | - | - | 100% |
| Bad Nachtlicht (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 36 | - | - | - | - |
| Bad Spiegellicht (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 459 | - | - | - | - |
| Battery 1 (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 13110 | - | - | - | 85% |
| Battery 2 (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 13148 | - | - | - | 78% |
| Battery Charge From Solar Dynamic Energy Cost (dynamic_energy_cost) | Reported | - | - | - | not armed | - | - | - | clock | 14 | - | - | - | - |
| Batwing Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Beetle Peperomia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Begonia Sinbad (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Bett Plug Left (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 1908 | - | - | - | - |
| Bett Plug Right (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 1869 | - | - | - | - |
| Bett Strip (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 287 | - | - | - | - |
| Birdseye (frigate) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| BKw (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 4538 | - | - | - | - |
| Blue Oil Fern (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Blue Star Fern (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Blue Vanda (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Boiler (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 134 | - | - | - | 91% |
| BookStack: Homeassistant Sync (bookstack_sync) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Brassidium orchid (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Button ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 3 | - | - | - | 100% |
| Canna lily (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Chinese Evergreen (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Chinese Hibiscus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Chinese Money Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Claret Hoya (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Coleus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Coleus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Coleus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Coleus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Corn Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Croton (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Cryptanthus Bivittatus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Cryptanthus Zonatus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| CUPRA Tavascan (ELECTRIC_VEHICLES) (octopus_germany) | Reported | - | - | - | not armed | - | - | - | clock | 274 | - | - | - | 98% |
| Cupra Tavascan (vag_connect) | Reported | - | - | - | not armed | - | - | - | seen | 100 | - | - | - | 98% |
| D9 Max Gen 2 (dreame_vacuum) | Reported | - | - | - | not armed | - | - | - | clock | 350 | - | - | - | - |
| Dachfenster Wintergarten Links (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 1 | - | - | - | 100% |
| Dachfenster Wintergarten Rechts (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 2 | - | - | - | 100% |
| Dendrobium (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Dendrobium Berry Oda (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Desk Paludarium Links (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 36 | - | - | - | - |
| Desk Paludarium Turm Links (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Desk Paludarium Turm Rechts (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Dieffenbachia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Dieffenbachia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Dieffenbachia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Ding Dong Tapo (frigate) | Reported | - | - | - | not armed | - | - | - | clock | 6858 | - | - | - | - |
| Doritaenopsis orchid (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Dove Orchid (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Dracaena pinguicula (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Duncan (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 847 | - | - | - | - |
| Duncan Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 1 | - | - | - | 98% |
| Duncan Lichtschalter (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 564 | - | - | - | - |
| Dunstabzugshaube (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 2351 | - | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Elephant ear (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Elephant ear (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Elephant ear (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Emerald Gem Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| EMQX Broker (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 2249 | - | - | - | - |
| Enya Schreibtisch (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 506 | - | - | - | - |
| Enyas Iphone (icloud3) | Reported | - | - | - | not armed | - | - | - | clock | 882 | - | - | - | - |
| esp32 c3 mini - bett nachtlicht (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 1220 | - | - | - | - |
| esp32 c3 mini - goe22-controll (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| esp32 c3 mini - large Paludarium (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 203 | - | - | - | - |
| esp32 c3 mini - picture light (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 188 | - | - | - | - |
| esp32 c3 mini - Treppenhaus (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 191 | - | - | - | - |
| esp32 c3 zero - epever (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 1883 | - | - | - | - |
| esp32 c6 zero - paludarium (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 233 | - | - | - | - |
| esp32 s3 zero - deye8k (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 632 | - | - | - | - |
| Esszimmer Licht (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 28 | - | - | - | - |
| Esszimmer Tür (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 6 | - | - | - | 100% |
| Everything Presence Lite f1c0d0 (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 276 | - | - | - | - |
| EZ1-M (apsystems) | Reported | - | - | - | not armed | - | - | - | clock | 26760 | - | - | - | - |
| False Christmas cactus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| False Shamrock (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Felicity LiFePO4 (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 4454 | - | - | - | 81.5% |
| Fenster Licht Hinten ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 483 | - | - | - | - |
| Fenster Licht Keller (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 134 | - | - | - | - |
| Fenster Licht Vorne ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 2206 | - | - | - | - |
| Fernleaf philodendron (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Fernseher (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 555 | - | - | - | - |
| Field maple (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Fishbone Cactus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Flamingo Lily (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Friendship Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Frigate (frigate) | Reported | - | - | - | not armed | - | - | - | clock | 31444 | - | - | - | - |
| Gang Bewegung (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 21 | - | - | - | 50% |
| Gang Bewegung Keller Tür (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 4 | - | - | - | 100% |
| Ganglicht ZigBee LED (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 74 | - | - | - | - |
| Gangsteckdose (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 61 | - | - | - | - |
| Garage Door Controller (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 200 | - | - | - | - |
| Garagedoor ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 9 | - | - | - | 59.5% |
| Garagentor (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 1515 | - | - | - | - |
| Gartenhaus Technik (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 53 | - | - | - | - |
| Gartenhaus USB Switch Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 41 | - | - | - | - |
| Gefrierschrank (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 2047 | - | - | - | - |
| go-eCharger 252682 (goecharger_mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 652885 | - | - | - | - |
| go-eCharger 270862 (goecharger_mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 664239 | - | - | - | - |
| Golden Pothos (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Grandis (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| GW1100A (ecowitt) | Reported | - | - | - | not armed | - | - | - | clock | 7875 | - | - | - | - |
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
| HA Percyta (ha_percyta) | Reported | - | - | - | not armed | - | - | - | clock | 749 | - | - | - | - |
| Heizraum Lüfter Abluft (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 492 | - | - | - | - |
| Heizraum Lüfter Zuluft (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 679 | - | - | - | - |
| Heizraum Wasser Sensor ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 5 | - | - | - | 100% |
| Heizung (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 1314 | - | - | - | - |
| Heizungsverteiler EG (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 2256 | - | - | - | - |
| Heizungsverteiler OG (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 71 | - | - | - | - |
| Herd CT Klemme Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 2690 | - | - | - | - |
| Hobbyraum kleines Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 1 | - | - | - | 100% |
| Hobbyraum Technik (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 185 | - | - | - | - |
| HomeAssistant (beszel_api) | Reported | - | - | - | not armed | - | - | - | clock | 3740 | - | - | - | - |
| Hooker’s Pitcher Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Hoya (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Hoya fitchii (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| iCloud3 Integration (icloud3) | Reported | - | - | - | not armed | - | - | - | clock | 206 | - | - | - | - |
| Internet & Server (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 1812 | - | - | - | - |
| Inverter (solarman) | Reported | - | - | - | not armed | - | - | - | clock | 427076 | - | - | - | 90% |
| Jewel alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Jewel alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Kaffeemaschine Philips (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 1646 | - | - | - | - |
| Kaffeemaschine Solis (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 1891 | - | - | - | - |
| Kallax Plant Light Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 50 | - | - | - | - |
| Keller Tapo (frigate) | Reported | - | - | - | not armed | - | - | - | clock | 6798 | - | - | - | - |
| Kinderbad (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 949 | - | - | - | - |
| Kinderbad Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| Kirkii Silver Blue (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Küche (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 1645 | - | - | - | - |
| Küche Wasser Sensor ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 3 | - | - | - | 100% |
| Kühlschrank Draußen (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 2005 | - | - | - | - |
| Kühlschrank Drinnen (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 2350 | - | - | - | - |
| L10s Ultra Gen 3 (dreame_vacuum) | Reported | - | - | - | not armed | - | - | - | clock | 163 | - | - | - | - |
| Laceleaf Japanese Maple (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Lacy Rabbit's Foot Fern (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| LED Strip Local (tuya_local) | Reported | - | - | - | not armed | - | - | - | clock | 715 | - | - | - | - |
| LENOVO Lenovo TB-J606F (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 992 | - | - | - | 43% |
| Mesh_24EB (cudy_router) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Mesh_69F2 (cudy_router) | Reported | - | - | - | not armed | - | - | - | clock | 1396 | - | - | - | - |
| MG MG4 ELECTRIC LSJWH4097RN105299 (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 25 | - | - | - | 94.7% |
| Mikrowelle (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 683 | - | - | - | - |
| Mistletoe Cactus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Money Tree (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Monstera (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Moth orchid (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Mother-in-law’s tongue (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Musa Dwarf Cavendish (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Müllsteckdose (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 57 | - | - | - | - |
| Neoregelia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Nous Chair Sensor ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 87% |
| O2 Router (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 3009 | - | - | - | - |
| Oncidium Tiny Twinkle 'Fragrance Fantasy' (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Orangina (tuya_local) | Reported | - | - | - | not armed | - | - | - | clock | 716 | - | - | - | - |
| Parlor Palm (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Phalenopsis 'Dora Blue' (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Phalenopsis Biondora (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Phalenopsis Hornglin Vicky 'variegata' (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Phalenopsis Odorion (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Phalenopsis Schilleriana x sib 'Prince' (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Philodendron (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Philodendron (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Philodendron (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Philodendron billietiae (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Philodendron campii (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Philodendron gigas (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Philodendron plowmanii (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Philodendron Subhastatum (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Pink Quill (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Pink Vanda (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Pitcher Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Pitcher Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Plant Tent (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 574 | - | - | - | - |
| Plant Tent Fan (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 44 | - | - | - | - |
| Polka Dot Begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Polka dot begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Polka Dot Begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Ponytail Palm (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Pool Pumpe (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pool Temperature ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 14 | - | - | - | 36% |
| Poolregenwasserpumpe (tuya_local) | Reported | - | - | - | not armed | - | - | - | clock | 2193 | - | - | - | - |
| Porcelain Flower (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Rain Sun Flower (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 191 | - | - | - | 90% |
| RaspberryPi (beszel_api) | Reported | - | - | - | not armed | - | - | - | clock | 2992 | - | - | - | - |
| Raven ZZ (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Red Bristle Philodendron (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Regal_Planzen (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 555 | - | - | - | - |
| Regenwasserpumpe (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 2326 | - | - | - | - |
| Renault Zoe (renault) | Reported | - | - | - | not armed | - | - | - | clock | 426 | - | - | - | 77% |
| Rex Begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Rice cactus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| rp2040-paludarium (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 144 | - | - | - | - |
| Rubber Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Rubber Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Rubber Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| S3 Zero - Kallax Licht (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 188 | - | - | - | - |
| s3-zero-lichtschranke (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 188 | - | - | - | - |
| Sago Palm (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Samurai dwarf (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Samurai dwarf (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Satin Pothos (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Sauger (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 3925 | - | - | - | - |
| scb (kostal_plenticore) | Reported | - | - | - | not armed | - | - | - | clock | 31458 | - | - | - | - |
| Schlafzimmer Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 4 | - | - | - | 81% |
| Schlafzimmer Treppenbeleuchtung ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 717 | - | - | - | - |
| Schreibtisch Links (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 1991 | - | - | - | - |
| Schreibtisch Links Power Strip (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 24 | - | - | - | - |
| Schreibtisch Rechts (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 1893 | - | - | - | - |
| Schreibtisch Rechts Power Strip (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 62 | - | - | - | - |
| Scindapsus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Sensation peace lily (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Server Plug (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 305 | - | - | - | - |
| Shawn (sunseeker) | Reported | - | - | - | not armed | - | - | - | clock | 15 | - | - | - | 92% |
| Silver Squill (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Silver Squill (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Smart Meter (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 4496 | - | - | - | - |
| Smart Valve controller (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Snake plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Snake plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Snake plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Snake Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Snake plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Snake plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Solar Forecast Energy AI (solar_forecast_eai) | Reported | - | - | - | not armed | - | - | - | clock | 41214 | - | - | - | - |
| Solar Forecast GPM (grid_price_monitor) | Reported | - | - | - | not armed | - | - | - | clock | 975 | - | - | - | - |
| Solar Forecast ML (solar_forecast_ml) | Reported | - | - | - | not armed | - | - | - | clock | 5252 | - | - | - | - |
| Solar Forecast STATS (sfml_stats) | Reported | - | - | - | not armed | - | - | - | clock | 5023 | - | - | - | - |
| Solar To Home Dynamic Energy Cost (dynamic_energy_cost) | Reported | - | - | - | not armed | - | - | - | clock | 14 | - | - | - | - |
| Soundmaster NR850 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Spider Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Spider Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Spülmaschine (ha_washdata) | Reported | - | - | - | not armed | - | - | - | clock | 18611 | - | - | - | - |
| Spülmaschine (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 11173 | - | - | - | - |
| Staghorn Fern (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Staghorn Fern (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Staghorn Fern (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Stephans Iphone (icloud3) | Reported | - | - | - | not armed | - | - | - | clock | 1084 | - | - | - | - |
| Strimmer (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 55 | - | - | - | - |
| String of Hearts (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| String of Pearls (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Striped Begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Striped Begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Sun Changing begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Sunlight Intensity (sunlight_intensity) | Reported | - | - | - | not armed | - | - | - | clock | 300 | - | - | - | - |
| T&H Bad ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 44 | - | - | - | 100% |
| T&H Duncan Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 24 | - | - | - | 100% |
| T&H Garage Gefrierschrank ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 64 | - | - | - | 100% |
| T&H Garage ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 15 | - | - | - | 38% |
| T&H Gefrierschrank Keller ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 35 | - | - | - | 100% |
| T&H Gästeklo Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 3 | - | - | - | 100% |
| T&H Hobbyraum ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 8 | - | - | - | 100% |
| T&H Kinderbad Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 21 | - | - | - | 100% |
| T&H Kostal Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 25 | - | - | - | 100% |
| T&H Kühlschrank Draußen ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 46 | - | - | - | 44% |
| T&H Kühlschrank Drinnen ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 28 | - | - | - | 86% |
| T&H Kühlschrank Keller ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 80 | - | - | - | 100% |
| T&H Terra LO (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 33 | - | - | - | 100% |
| T&H Terra LU (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 37 | - | - | - | 100% |
| T&H Terra RO (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 34 | - | - | - | 100% |
| T&H Terra RU (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 33 | - | - | - | 100% |
| T&H Waschküche ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 32 | - | - | - | 100% |
| T&H Weinkeller ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 11 | - | - | - | 56% |
| Tavascan (tibber) | Reported | - | - | - | not armed | - | - | - | clock | 1865 | - | - | - | 98% |
| Terrarium Controller (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 84 | - | - | - | - |
| Terrasse Tapo (frigate) | Reported | - | - | - | not armed | - | - | - | clock | 6842 | - | - | - | - |
| Tibber Pulse+Bridge (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Tibber Pulse+Bridge \[local push\] (tibber_local) | Reported | - | - | - | not armed | - | - | - | clock | 132570 | - | - | - | **0%** |
| Treppe LED Lichterkette Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 646 | - | - | - | - |
| Treppenhaus (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 51 | - | - | - | 100% |
| Trockner & Waschmaschine Button (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 3 | - | - | - | 100% |
| Trockner (ha_washdata) | Reported | - | - | - | not armed | - | - | - | clock | 11241 | - | - | - | - |
| Trockner (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 7490 | - | - | - | - |
| Ugreen Nas (beszel_api) | Reported | - | - | - | not armed | - | - | - | clock | 7106 | - | - | - | - |
| Umbrella Tree (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Ups0 (nut) | Reported | - | - | - | not armed | - | - | - | clock | 1911 | - | - | - | 100% |
| US2000 (nut) | Reported | - | - | - | not armed | - | - | - | clock | 92 | - | - | - | 100% |
| Vanilla Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Vanilla Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Variegated Giant Pothos (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Variegated ivy (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Variegated lance leaf pothos (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Variegated Peace Lily (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Velux WLR 160 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Velvet Cardboard Anthurium (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Velvet Leaf Philodendron (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Waschküche Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 3 | - | - | - | 100% |
| Waschmaschine (ha_washdata) | Reported | - | - | - | not armed | - | - | - | clock | 12747 | - | - | - | - |
| Waschmaschine (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 7495 | - | - | - | - |
| Watermeter (homewizard) | Reported | - | - | - | not armed | - | - | - | clock | 8966 | - | - | - | - |
| Weeping Fig (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Weihnachtsbaum ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Whale fin snake plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| White IR Sender (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 1 | - | - | - | 54% |
| Wintergarten Plant Light (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Wintergarten Tür (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 2 | - | - | - | 100% |
| Wohnzimmer (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 1742 | - | - | - | - |
| Wohnzimmer Pflanzenlampe (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 136 | - | - | - | - |
| ZbDongel M21 Router Garage (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 8 | - | - | - | - |
| ZbDongel M21 Router Gartenhaus (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 12 | - | - | - | - |
| Zirkulationspumpe ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 413 | - | - | - | - |
| Zz Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |
| Zz Zenzi (planta) | Reported | - | - | - | not armed | - | - | - | clock | 75 | - | - | - | - |

347 watched devices.
