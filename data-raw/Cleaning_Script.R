library(tidyverse)
library(readxl)

WorldPopulation <- read_excel("data-raw/World_Population.xlsx",
                              sheet = "ESTIMATES",
                              range = "A17:BZ306") %>%
  filter(Type == "Country/Area") %>%
  mutate(CountryName = `Region, subregion, country or area *`) %>%
  select(CountryName, 8:78) %>%
  pivot_longer(2:72, names_to  = "Year", values_to = "Population") %>%
  mutate(Year = as.numeric(Year)) %>%
  mutate(Population = as.numeric(Population))

usethis::use_data(WorldPopulation, overwrite = TRUE)
