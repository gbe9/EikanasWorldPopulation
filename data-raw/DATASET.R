library(tidyverse)
library(readxl)
popWorld <- read_xlsx("data-raw/World_Population.xlsx",
                      sheet = 1,
                      range = "A17:BZ306")
popWorld <- popWorld[popWorld$Type == "Country/Area", ]
# The above line was generated using AI. It updates the popWorld data set to
# keep only rows where the Type variable is equal to "Country/Area".
WorldPopulation <- popWorld %>%
  select(c(3, 8:78)) %>%
  mutate(across(2:72, as.numeric)) %>%
  # The above line of code was generated using AI. It uses mutate and
  # as.numeric to change columns 2 through 72 from character to numeric.
  pivot_longer(2:72, names_to = "Year", values_to = "Population") %>%
  mutate(Country = `Region, subregion, country or area *`) %>%
  select(4,2,3)

WorldPopulation$Year <- as.factor(WorldPopulation$Year)
WorldPopulation$Country <- as.factor(WorldPopulation$Country)

usethis::use_data(WorldPopulation, overwrite = TRUE)
