# Helper plotting functions for CPI Analysis
library(ggplot2)
plot_cpi_series <- function(df) {
  ggplot(df, aes(x = Date, y = CPI)) +
    geom_line() + geom_point() +
    labs(title = "CPI Time Series", x = "Date", y = "CPI Index") +
    theme_minimal()
}

plot_inflation_rates <- function(df) {
  ggplot(df, aes(x = Date)) +
    geom_line(aes(y = MonthlyInflation)) +
    geom_line(aes(y = AnnualInflation), linetype = "dashed") +
    labs(title = "Monthly and Annual Inflation Rates", y = "Percent", x = "Date") +
    theme_minimal()
}
