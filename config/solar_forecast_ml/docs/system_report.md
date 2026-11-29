# Solar Forecast ML - System Report
> Generated: 2026-11-29 23:31 | System: 0.0 kWp

---

## Panel Geometry (configured)

No active panel-group geometry is available.

---

## Performance

**Record Peak:** 0.00 kW (N/A)

**Total Production:** 0.0 kWh

**Average Accuracy:** 0.0%

### Seasonal Production

| Season | Best Day | Avg Daily | Total |
|--------|----------|-----------|-------|
| Winter | - | - | - |
| Spring | - | - | - |
| Summer | - | - | - |
| Autumn | - | - | - |

---

## Physics calibration telemetry

Diagnosis only. Living correction factors are unchanged.
This section is the support evidence channel for fleet step-3 gates.

**Learning contract:** not yet written

### GHI sensor geometry (diagnosis a)

Lookback window: 90 days (product constant, not a single-plant history length).
v1 contrast is east azimuth 45-135 vs west 225-315 at the same elevation bin. South-facing obstacles and southern-hemisphere morning/afternoon swap are not scored (those bins stay `other`).
Diagnosis bin floor: 5 samples. A later behavior/mask path (b) is not implemented and must use 12 samples (`CEILING_MIN_BIN_SAMPLES`), never the diagnosis floor.
Headline east/west k_p90 pools raw samples per (elevation, sector); it uses elevation bins 20 and above. Lower overlapping pairs stay in the raw bins and the overlapping count. If those pairs are the only overlap, diagnosis is `contrast_below_headline_elevation` and the headline stays n/a.

Not yet available. Needs local GHI actuals and one end-of-day run.

### Hourly physics-factor shape

Not yet available. Needs one physics-calibration end-of-day run.

### Sample ledger

No sample-ledger rows yet.


---

## Message from the Captain's Log

> *"The needs of the many outweigh the needs of the few... use solar power. - Spock"*

Live long and prosper!

---

*Report by Solar Forecast ML*

*Created with solar power by [Zara-Toorox](https://github.com/Zara-Toorox)*