# CPI Analysis (Turkey)

**Project name:** CPI Analysis (Turkey)  
**Repository name suggestion:** `cpi-analysis-turkey`  
**Short description:** Time-series analysis of Turkey's Consumer Price Index (CPI) with data processing, visualization, decomposition, and ARIMA forecasting. All materials are prepared in English and suitable for publishing on GitHub.

## Contents
- `data/` : sample CSV and instructions to place official CPI data (from TURKSTAT or other sources).
- `scripts/analysis.R` : main R script that performs data loading, preprocessing, visualization, decomposition, and forecasting.
- `scripts/plot_functions.R` : helper plotting functions.
- `results/` : exported plots and forecast CSV (generated after running the script).
- `docs/` : short project report template (R Markdown).
- `README.md` : this file.

## How to use
1. Clone the repository:
```bash
git clone https://github.com/<your-username>/cpi-analysis-turkey.git
cd cpi-analysis-turkey
```

2. Place your CPI data CSV into `data/` named `cpi_turkey.csv`. The expected format:
- `Date` column in `YYYY-MM` or `YYYY-MM-DD` format
- `CPI` column with numeric CPI index values

A small sample file is already included as `data/sample_cpi_turkey.csv`.

3. Open R or RStudio and run:
```r
# from project root
source("scripts/analysis.R")
```

This will produce plots into `results/` and a forecast CSV `results/forecast_cpi.csv`.

## Data source suggestions
- TURKSTAT (Turkish Statistical Institute) - Consumer Price Index (CPI)
- OECD or World Bank if you prefer an international comparison

## License
This project is released under the MIT License. See `LICENSE` for details.

