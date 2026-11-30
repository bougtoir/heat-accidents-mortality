# Heat and traffic-crash mortality (United States and Japan)

Code and processed data for an ecological time-series analysis of daily
traffic-crash deaths and **local seasonal temperature anomalies** (the departure
of daily mean temperature from each spatial unit's day-of-year climatology).

- **United States:** state-day panel, NHTSA Fatality Analysis Reporting System (FARS), 2016–2022.
- **Japan:** prefecture-day panel, National Police Agency accident open data, 2019–2024 (exploratory external comparison).

Quasi-Poisson distributed-lag models with unit fixed effects, region-specific
seasonal splines, long-term trend and day-of-week terms separate same-day,
1–3 day and 4–10 day associations. Additional analyses: road-user, age, crash
hour and crash-circumstance strata (exploratory); activity, precipitation and
heat-stress controls; a model-based net attributable burden; and an
illustrative uniform-warming scenario translation (not a forecast).

The results are population-level associations. They do not establish that heat
caused any individual crash; FARS and NPA records carry no heat diagnosis.

## Reproduce

```bash
python3 -m pip install -r requirements.txt
make all       # refit US and Japan models from data/processed panels -> result CSVs + figures
make figures   # redraw figures from the result CSVs only
make test      # unit tests
```

`make all` uses the committed processed panels in `data/processed/` and needs
no network access or API keys. Principal results are written to
`data/processed/us_lag_response.csv`, `us_anomaly_response.csv`,
`us_attributable.csv`, `us_subgroup_response.csv`,
`us_sensitivity_controls.csv`, `us_contrast_sensitivity.csv` and the `jp_*`
equivalents; model summaries go to `output/*_model_summary.txt`; figures to
`output/figures/`.

To rebuild the processed panels from the original public sources (downloads
into `data/raw/`, network access required):

```bash
export CENSUS_API_KEY=...   # US county population (temperature weighting) and state population
export EIA_API_KEY=...      # US weekly gasoline supplied (sensitivity analysis only)
make data
```

Note: rebuilding the panels from the current public source files yields a
slightly larger US panel (130,407 state-days / 273,427 deaths) than the
committed panel used for the reported results (129,897 / 272,586); the rate
ratios reproduce.

## Data sources (all public)

| Data | Source |
|------|--------|
| US traffic fatalities | NHTSA FARS `https://static.nhtsa.gov/nhtsa/downloads/FARS/{YEAR}/National/` |
| Temperature, precipitation, humidity (both countries) | NOAA GHCN-Daily `https://www.ncei.noaa.gov/pub/data/ghcn/daily/` |
| US county centroids | Census 2023 Gazetteer |
| US state annual population | Census Population Estimates Program |
| US state annual VMT | FHWA Highway Statistics VM-2 |
| US monthly VMT / gasoline | FHWA Traffic Volume Trends (via FRED `TRFVOLUSM227NFWA`); EIA `PET.WGFUPUS2.W` |
| US coded direct-heat deaths | CDC WONDER Underlying Cause of Death, ICD-10 X30 |
| Japan traffic fatalities | National Police Agency accident open data (`honhyo_YYYY.csv`) |

## Layout

```
scripts/         build_*.py (data panels)  analyze_*.py, sensitivity_contrast.py (models)
                 figures_us.py, figures_japan.py  model.py, dlnm.py
data/processed/  analysis-ready panels and result CSVs
output/          model summaries and figures/
tests/           unit tests
```
