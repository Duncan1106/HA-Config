# Solar Forecast ML - System Report
> Generated: 2026-12-19 23:30 | System: 18.63 kWp

---

## Panel Geometry (configured)

| Group | Capacity | Tilt | Azimuth | Orientation |
|-------|----------|------|---------|-------------|
| Gruppe 1 | 7.500 kWp | 32.0 deg | 230.0 deg | South-West |
| Gruppe 2 | 10.300 kWp | 32.0 deg | 50.0 deg | North-East |
| Gruppe 3 | 0.830 kWp | 35.0 deg | 230.0 deg | South-West |

**Topology valid from:** 2026-12-18T15:51:50.558222+01:00

---

## Performance

**Record Peak:** 3.03 kW (2026-12-19)

**Total Production:** 12.9 kWh

**Average Accuracy:** 82.9%

### Seasonal Production

| Season | Best Day | Avg Daily | Total |
|--------|----------|-----------|-------|
| Winter | 8.17 kWh | 6.45 kWh | 12.9 kWh |
| Spring | - | - | - |
| Summer | - | - | - |
| Autumn | - | - | - |

---

## Physics calibration telemetry

Diagnosis only. Living correction factors are unchanged.
This section is the support evidence channel for fleet step-3 gates.

**Learning contract:** physics_calibration_raw_forecast_v5 (3 groups)

### GHI sensor geometry (diagnosis a)

Lookback window: 90 days (product constant, not a single-plant history length).
v1 contrast is east azimuth 45-135 vs west 225-315 at the same elevation bin. South-facing obstacles and southern-hemisphere morning/afternoon swap are not scored (those bins stay `other`).
Diagnosis bin floor: 5 samples. A later behavior/mask path (b) is not implemented and must use 12 samples (`CEILING_MIN_BIN_SAMPLES`), never the diagnosis floor.
Headline east/west k_p90 pools raw samples per (elevation, sector); it uses elevation bins 20 and above. Lower overlapping pairs stay in the raw bins and the overlapping count. If those pairs are the only overlap, diagnosis is `contrast_below_headline_elevation` and the headline stays n/a.

| Computed on | Hours | Bins | Overlapping elev | Max east/west k_p90 | Diagnosis |
|-------------|-------|------|------------------|---------------------|-----------|
| 2026-12-19 | 9 | 8 | 0 | n/a | insufficient_same_elevation_east_west |

| Elev | Sector | Hours | k_avg | k_p90 | k_max | Headline |
|------|--------|-------|-------|-------|-------|----------|
| 10 | west | 1 | 0.000 | 0.000 | 0.000 | no |
| 20 | west | 1 | 0.023 | 0.023 | 0.023 | no |

### Hourly physics-factor shape

Not yet available. Needs one physics-calibration end-of-day run.

### Sample ledger

| Physics ref kind | Samples | Ratio clamp hits |
|------------------|---------|------------------|
| forecast_physics | 22 | 0 |


---

## Message from the Captain's Log

> *"The sun is the source of all life. Even in the 24th century, we still look to the stars. - Captain Picard"*

Live long and prosper!

---

*Report by Solar Forecast ML*

*Created with solar power by [Zara-Toorox](https://github.com/Zara-Toorox)*