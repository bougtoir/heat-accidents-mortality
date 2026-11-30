PY = python3
S  = scripts

# Public reproduction interface (works from a clean clone using the committed
# processed panels in data/processed/):
#   make all      refit the US and Japan models -> result CSVs + figures
#   make figures  redraw the figures from the result CSVs
#   make test     unit tests
# `make data` re-downloads and rebuilds the processed panels from the public
# sources (network access; CENSUS_API_KEY / EIA_API_KEY, see README).

.PHONY: all analysis us japan figures data data_us data_jp test clean

all: analysis figures

analysis: us japan
	$(PY) $(S)/sensitivity_contrast.py

## --- data building (downloads public sources into data/raw) ---
data: data_us data_jp

data_us:
	$(PY) $(S)/build_fars.py
	$(PY) $(S)/build_fars_strata.py
	$(PY) $(S)/build_temperature.py
	$(PY) $(S)/build_humidity.py
	$(PY) $(S)/build_controls.py
	$(PY) $(S)/build_state_controls.py
	$(PY) $(S)/build_cdc_heat.py

data_jp:
	$(PY) $(S)/build_japan.py
	$(PY) $(S)/build_jp_strata.py
	$(PY) $(S)/build_jp_density.py

## --- analysis (from data/processed panels) ---
us:
	$(PY) $(S)/analyze_us.py
	$(PY) $(S)/analyze_us_strata.py

japan:
	$(PY) $(S)/analyze_japan.py

## --- figures ---
figures:
	$(PY) $(S)/figures_us.py
	$(PY) $(S)/figures_japan.py

test:
	$(PY) -m pytest -q tests

clean:
	rm -f output/*.txt output/figures/*

# Private manuscript/submission builders (not part of the public export).
-include submission.mk
