# Device Sentinel v0.31.12 Learned Statistics

Written 19 December 2026 at 01:45 (setup)

How to read this file: [The Diagnostic Reports](https://github.com/TheThinkingHome/device_sentinel/wiki/The-Diagnostic-Reports) on the Device Sentinel wiki.

All series read newest first. SIGNAL is each device's daily low, its time-weighted 5th percentile, over the last 30 days. A bad day, one whose low fell below that day's bad-day line, is ~~struck~~; the lowest day is **bold**; a rail-only day shows as a dash. ITS NORMAL and BAD-DAY LINE are today's, the figures the dashboard shows on the device's page: a link is weak on a day its low falls below the bad-day line. A warning sign at the front of the cell marks a device that spoke for three days and said nothing but the rail fill value: a stuck reading that shows as perfect signal and is the opposite, a near-certain fault worth a power cycle or a re-bind. BAT LEVEL is the daily battery level, with any reading at or below the low threshold **bold**. excl means signal-muted: still recorded, not judged.

STATUS is Reported (judged for everything) or Muted with the reason in parentheses: GLB global (all judgment off), BAT battery, SIG signal, FRZ freeze, UNAV unavailable. GLB shows alone; the section reasons combine, Muted (BAT, FRZ). A muted device keeps recording; muting suppresses judgment, not observation.

Rule: a device's freeze window is the shorter of two rhythms, plus the grace margin. TRIMMED is the **Trimmed Maximum**: of the last 14 days' longest gaps, the top 1 are ~~set aside~~ and the longest of the rest is the rhythm. k=1 once a device has 7 daily maxima; below that nothing is trimmed and the window basis is the plain maximum (too few samples to tell an outlier from the rhythm).

LOG-NORMAL is the **Log-Normal Percentile**: from a device's 28th day, over up to its last 42, it works on the logarithm of each day's longest gap, sets aside every day more than 2.5 spreads above or below the mean, again until none is, and takes the mean of the rest plus 1.2816 spreads, the 90th-percentile day; the spread never reads below 0.15. A firmware update, a battery change or a re-pair starts its days again. RULE IN USE names the shorter, with the days it read; WINDOW is the wait judgment uses. DAYS READ / SET ASIDE and TYPICAL / SPREAD are the Log-Normal Percentile's working: TYPICAL is the device's usual longest gap and SPREAD how far its days scatter around it, as a share.

Tunables: grace 300 s, storm 15 devices/2 s (exempt at 10/h), taint debounce 10 min + 10% of window, arming floor 7 days, judge on 14 days, keep 180 days.

## Devices With a Fault (0)

As of 19 December 2026 at 01:45, nothing is frozen, unavailable, unknown, having short drop-outs, low on battery, or railed.

## Learned Statistics

| DEVICE (INTEGRATION) | STATUS | GAPS (K=1) | TRIMMED | LOG-NORMAL | RULE IN USE | WINDOW | DAYS READ / SET ASIDE | TYPICAL / SPREAD | CLOCK | EVENTS | SIGNAL | ITS NORMAL | BAD-DAY LINE | BAT LEVEL (floors alkaline 10% / lithium 20% / rechargeable 20%) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| AC Din Rail Switch (tuya_local) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Aeotec Repeater 2 (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Alii Fig (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Alocasia boyceana (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Alocasia Dragons Breath (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Alocasia scalprum (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Aloe Vera (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Aloe Vera (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Amazonian Zebra Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Angel wings (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Angel wings (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Ankleidezimmer Pflanzenlampe (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Aqara Vibration & Gilt Sensor (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 50% |
| Arrowhead plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Arrowhead plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Autos Tapo (frigate) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Backofen (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Bad (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Bad Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| Bad Nachtlicht (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Bad Spiegellicht (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Battery 1 (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 67% |
| Battery 2 (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 58% |
| Battery Charge From Solar Dynamic Energy Cost (dynamic_energy_cost) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Batwing Alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Beetle Peperomia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Begonia Sinbad (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Bett Plug Left (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Bett Plug Right (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Bett Strip (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Birdseye (frigate) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| BKw (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Blue Oil Fern (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Blue Star Fern (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Blue Vanda (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Boiler (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 91% |
| BookStack: Homeassistant Sync (bookstack_sync) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Brassidium orchid (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Button ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| Canna lily (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Chinese Evergreen (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Chinese Hibiscus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Chinese Money Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Claret Hoya (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Coleus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Coleus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Coleus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Coleus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Corn Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Croton (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Cryptanthus Bivittatus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Cryptanthus Zonatus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| CUPRA Tavascan (ELECTRIC_VEHICLES) (octopus_germany) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 98% |
| Cupra Tavascan (vag_connect) | Reported | - | - | - | not armed | - | - | - | seen | 0 | - | - | - | 98% |
| D9 Max Gen 2 (dreame_vacuum) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Dachfenster Wintergarten Links (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| Dachfenster Wintergarten Rechts (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| Dendrobium (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Dendrobium Berry Oda (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Desk Paludarium Links (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Desk Paludarium Turm Links (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Desk Paludarium Turm Rechts (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Dieffenbachia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Dieffenbachia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Dieffenbachia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Ding Dong Tapo (frigate) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Doritaenopsis orchid (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Dove Orchid (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Dracaena pinguicula (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Duncan (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Duncan Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 98% |
| Duncan Lichtschalter (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Dunstabzugshaube (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Dwarf Elephant Ear (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Elephant ear (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Elephant ear (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Elephant ear (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Emerald Gem Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| EMQX Broker (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Enya Schreibtisch (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Enyas Iphone (icloud3) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| esp32 c3 mini - bett nachtlicht (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| esp32 c3 mini - goe22-controll (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| esp32 c3 mini - large Paludarium (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| esp32 c3 mini - picture light (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| esp32 c3 mini - Treppenhaus (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| esp32 c3 zero - epever (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| esp32 c6 zero - paludarium (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| esp32 s3 zero - deye8k (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Esszimmer Licht (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Esszimmer Tür (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| Everything Presence Lite f1c0d0 (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| EZ1-M (apsystems) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| False Christmas cactus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| False Shamrock (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Felicity LiFePO4 (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 62.5% |
| Fenster Licht Hinten ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Fenster Licht Keller (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Fenster Licht Vorne ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Fernleaf philodendron (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Fernseher (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Field maple (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Fishbone Cactus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Flamingo Lily (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Friendship Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Frigate (frigate) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Gang Bewegung (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 50% |
| Gang Bewegung Keller Tür (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| Ganglicht ZigBee LED (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Gangsteckdose (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Garage Door Controller (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Garagedoor ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 59.5% |
| Garagentor (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Gartenhaus Technik (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Gartenhaus USB Switch Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Gefrierschrank (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| go-eCharger 252682 (goecharger_mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| go-eCharger 270862 (goecharger_mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Golden Pothos (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Grandis (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| GW1100A (ecowitt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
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
| Gästeklo Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| HA Percyta (ha_percyta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Heizraum Lüfter Abluft (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Heizraum Lüfter Zuluft (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Heizraum Wasser Sensor ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| Heizung (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Heizungsverteiler EG (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Heizungsverteiler OG (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Herd CT Klemme Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Hobbyraum kleines Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| Hobbyraum Technik (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| HomeAssistant (beszel_api) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Hooker’s Pitcher Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Hoya (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Hoya fitchii (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| iCloud3 Integration (icloud3) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Internet & Server (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Inverter (solarman) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 87% |
| Jewel alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Jewel alocasia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Kaffeemaschine Philips (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Kaffeemaschine Solis (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Kallax Plant Light Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Keller Tapo (frigate) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Kinderbad (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Kinderbad Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| Kirkii Silver Blue (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Küche (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Küche Wasser Sensor ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| Kühlschrank Draußen (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Kühlschrank Drinnen (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| L10s Ultra Gen 3 (dreame_vacuum) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Laceleaf Japanese Maple (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Lacy Rabbit's Foot Fern (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| LED Strip Local (tuya_local) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| LENOVO Lenovo TB-J606F (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 43% |
| Mesh_24EB (cudy_router) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Mesh_69F2 (cudy_router) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| MG MG4 ELECTRIC LSJWH4097RN105299 (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 94.7% |
| Mikrowelle (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Mistletoe Cactus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Money Tree (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Monstera (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Moth orchid (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Mother-in-law’s tongue (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Musa Dwarf Cavendish (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Müllsteckdose (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Neoregelia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Nous Chair Sensor ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 87% |
| O2 Router (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Oncidium Tiny Twinkle 'Fragrance Fantasy' (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Orangina (tuya_local) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Parlor Palm (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Phalenopsis 'Dora Blue' (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Phalenopsis Biondora (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Phalenopsis Hornglin Vicky 'variegata' (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Phalenopsis Odorion (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Phalenopsis Schilleriana x sib 'Prince' (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Philodendron (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Philodendron (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Philodendron (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Philodendron billietiae (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Philodendron campii (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Philodendron gigas (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Philodendron plowmanii (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Philodendron Subhastatum (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pink Quill (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pink Vanda (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pitcher Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pitcher Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pitcher Plant - Mixed varieties (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Plant Tent (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Plant Tent Fan (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Polka Dot Begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Polka dot begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Polka Dot Begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Ponytail Palm (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pool Pumpe (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Pool Temperature ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 36% |
| Poolregenwasserpumpe (tuya_local) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Porcelain Flower (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Rain Sun Flower (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 90% |
| RaspberryPi (beszel_api) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Raven ZZ (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Red Bristle Philodendron (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Regal_Planzen (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Regenwasserpumpe (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Renault Zoe (renault) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 77% |
| Rex Begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Rice cactus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| rp2040-paludarium (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Rubber Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Rubber Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Rubber Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| S3 Zero - Kallax Licht (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| s3-zero-lichtschranke (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Sago Palm (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Samurai dwarf (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Samurai dwarf (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Satin Pothos (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Sauger (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| scb (kostal_plenticore) | Reported | - | - | - | not armed | - | - | - | clock | 14 | - | - | - | - |
| Schlafzimmer Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 81% |
| Schlafzimmer Treppenbeleuchtung ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Schreibtisch Links (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Schreibtisch Links Power Strip (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Schreibtisch Rechts (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Schreibtisch Rechts Power Strip (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Scindapsus (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Sensation peace lily (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Server Plug (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Shawn (sunseeker) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 92% |
| Silver Squill (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Silver Squill (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Smart Meter (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Smart Valve controller (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Snake plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Snake plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Snake plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Snake Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Snake plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Snake plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Solar Forecast Energy AI (solar_forecast_eai) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Solar Forecast GPM (grid_price_monitor) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Solar Forecast ML (solar_forecast_ml) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Solar Forecast STATS (sfml_stats) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Solar To Home Dynamic Energy Cost (dynamic_energy_cost) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Soundmaster NR850 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Spider Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Spider Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Spülmaschine (ha_washdata) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Spülmaschine (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Staghorn Fern (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Staghorn Fern (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Staghorn Fern (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Stephans Iphone (icloud3) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Strimmer (esphome) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| String of Hearts (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| String of Pearls (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Striped Begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Striped Begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Sun Changing begonia (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Sunlight Intensity (sunlight_intensity) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| T&H Bad ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| T&H Duncan Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| T&H Garage Gefrierschrank ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| T&H Garage ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 38% |
| T&H Gefrierschrank Keller ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| T&H Gästeklo Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| T&H Hobbyraum ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| T&H Kinderbad Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| T&H Kostal Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| T&H Kühlschrank Draußen ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 44% |
| T&H Kühlschrank Drinnen ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 86% |
| T&H Kühlschrank Keller ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| T&H Terra LO (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| T&H Terra LU (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| T&H Terra RO (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| T&H Terra RU (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| T&H Waschküche ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| T&H Weinkeller ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 56% |
| Tavascan (tibber) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 98% |
| Terrarium Controller (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Terrasse Tapo (frigate) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Tibber Pulse+Bridge (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Tibber Pulse+Bridge \[local push\] (tibber_local) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | **0%** |
| Treppe LED Lichterkette Zigbee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Treppenhaus (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| Trockner & Waschmaschine Button (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| Trockner (ha_washdata) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Trockner (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Ugreen Nas (beszel_api) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Umbrella Tree (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Ups0 (nut) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| US2000 (nut) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| Vanilla Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Vanilla Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Variegated Giant Pothos (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Variegated ivy (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Variegated lance leaf pothos (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Variegated Peace Lily (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Velux WLR 160 (infrared_remotes) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Velvet Cardboard Anthurium (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Velvet Leaf Philodendron (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Waschküche Fenster (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| Waschmaschine (ha_washdata) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Waschmaschine (tasmota) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Watermeter (homewizard) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Weeping Fig (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Weihnachtsbaum ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Whale fin snake plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| White IR Sender (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 54% |
| Wintergarten Plant Light (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Wintergarten Tür (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | 100% |
| Wohnzimmer (tuya) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Wohnzimmer Pflanzenlampe (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| ZbDongel M21 Router Garage (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| ZbDongel M21 Router Gartenhaus (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Zirkulationspumpe ZigBee (mqtt) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Zz Plant (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |
| Zz Zenzi (planta) | Reported | - | - | - | not armed | - | - | - | clock | 0 | - | - | - | - |

347 watched devices.
