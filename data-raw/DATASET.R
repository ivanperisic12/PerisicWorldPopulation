library(tidyverse)
library(readxl)

Population <- read_excel(
  "data-raw/World_Population.xlsx",
  sheet = "ESTIMATES",
  skip = 16
)

WorldPopulation <- Population %>%
  filter(Variant == "Estimates") %>%
  filter(Type == "Country/Area") %>%
  select(
    `Country Name` = `Region, subregion, country or area *`,
    matches("^(195[0-9]|196[0-9]|197[0-9]|198[0-9]|199[0-9]|200[0-9]|201[0-9]|2020)$")
  ) %>%
  mutate_at(
    vars(matches("^(195[0-9]|196[0-9]|197[0-9]|198[0-9]|199[0-9]|200[0-9]|201[0-9]|2020)$")),
    as.numeric
  )

usethis::use_data(WorldPopulation, overwrite = TRUE)
