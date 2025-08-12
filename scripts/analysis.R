# CPI Analysis (Turkey)
# Fully English project script.
# Expected input: data/cpi_turkey.csv with columns Date (YYYY-MM or YYYY-MM-DD) and CPI (numeric)

# Uncomment the following to install required packages:
# install.packages(c("tidyverse", "lubridate", "forecast", "tsibble", "feasts", "fable"))

library(tidyverse)
library(lubridate)
library(forecast)  # for auto.arima and forecasting
# optionally: library(tsibble); library(feasts); library(fable)

source("scripts/plot_functions.R")

# Helper: read data (prefer user-provided file; fallback to sample)
data_file <- "data/cpi_turkey.csv"
if (!file.exists(data_file)) {
  message("data/cpi_turkey.csv not found. Using sample_cpi_turkey.csv")
  data_file <- "data/sample_cpi_turkey.csv"
}

df <- read_csv(data_file, col_types = cols(
  Date = col_character(),
  CPI = col_double()
))

# Parse Date
# Try year-month, otherwise try full date
if (all(grepl('^\\d{4}-\\d{2}$', df$Date))) {
  df <- df %>% mutate(Date = ym(Date))
} else {
  df <- df %>% mutate(Date = ymd(Date))
}

df <- df %>% arrange(Date)

# Compute monthly and annual inflation rates (percentage)
df <- df %>%
  mutate(MonthlyInflation = (CPI / lag(CPI) - 1) * 100,
         AnnualInflation = (CPI / lag(CPI, 12) - 1) * 100)

# Save processed data
if (!dir.exists("results")) dir.create("results")

write_csv(df, "results/processed_cpi.csv")

# Plot series
p1 <- plot_cpi_series(df)
ggsave("results/cpi_series.png", plot = p1, width = 8, height = 4)

p2 <- plot_inflation_rates(df)
ggsave("results/inflation_rates.png", plot = p2, width = 8, height = 4)

# Time series forecasting with ARIMA
# Convert to ts object (monthly frequency)
start_year <- year(min(df$Date))
start_month <- month(min(df$Date))
cpi_ts <- ts(df$CPI, start = c(start_year, start_month), frequency = 12)

fit <- auto.arima(cpi_ts)
fc <- forecast(fit, h = 12)  # 12-month forecast

# Export forecast to CSV
fc_df <- data.frame(
  Date = seq(max(df$Date) %m+% months(1), by = "month", length.out = 12),
  PointForecast = as.numeric(fc$mean),
  Lo80 = as.numeric(fc$lower[,1]),
  Hi80 = as.numeric(fc$upper[,1]),
  Lo95 = as.numeric(fc$lower[,2]),
  Hi95 = as.numeric(fc$upper[,2])
)
write_csv(fc_df, "results/forecast_cpi.csv")

# Save forecast plot
png("results/forecast_plot.png", width = 900, height = 500)
plot(fc, main = "ARIMA Forecast for CPI (next 12 months)")
dev.off()

message("Analysis complete. Results written to /results. Review README for next steps.")
