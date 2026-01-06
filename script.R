set.seed(42)

library(dplyr)
library(lubridate)

dir.create("data/raw", recursive = TRUE, showWarnings = FALSE)

n_customers <- 8000
n_apps <- 12000

customers <- tibble(
  customer_id = sprintf("C%06d", 1:n_customers),
  dob_year = sample(1955:2003, n_customers, replace = TRUE),
  region = sample(
    c("London", "South East", "North West", "Midlands", "Scotland"),
    n_customers,
    replace = TRUE,
    prob = c(0.3, 0.2, 0.2, 0.2, 0.1)
  ),
  tenure_at_address_months = round(rgamma(n_customers, 2, 1/18))
)

write.csv(customers, "data/raw/customers.csv", row.names = FALSE)

apps <- tibble(
  application_id = sprintf("A%07d", 1:n_apps),
  customer_id = sample(customers$customer_id, n_apps, replace = TRUE),
  application_date = as.Date("2022-01-01") + sample(0:729, n_apps, TRUE),
  annual_income_gbp = rlnorm(n_apps, meanlog = 10.5, sdlog = 0.6),
  requested_amount_gbp = runif(n_apps, 500, 20000),
  debt_to_income = rbeta(n_apps, 2, 5),
  prior_delinquencies_12m = rpois(n_apps, 0.4)
)

logit_pd <- -3 +
  2.5 * apps$debt_to_income +
  0.6 * apps$prior_delinquencies_12m +
  0.00002 * apps$requested_amount_gbp

pd_true <- plogis(logit_pd)
apps$target_default_12m <- rbinom(n_apps, 1, pd_true)

write.csv(apps, "data/raw/applications.csv", row.names = FALSE)

