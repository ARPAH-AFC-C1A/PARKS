##############################################
## created: 8/28/2026  
## last modified: 12/14/2026
## author: tyler mcdaniel
## purpose: create Acute Natural Hazard data
##############################################

library(sf)
library(ggplot2)
library(tidyverse)
library(magrittr)
library(janitor)

setwd("/Users/tylermcdaniel/Library/CloudStorage/GoogleDrive-tylermc@stanford.edu/My Drive/ARPA-H/data/calfire")

# wildfires - CA only for now
wildfires <- st_read("raw_data/California_Historic_Fire_Perimeters_6906303107449295773.geojson")

# clean names
wildfires_clean <- wildfires %>%
  clean_names()

# limit to vars of interest
wildfires_clean %<>%
  select(objectid, year, fire_name,
         alarm_date, cont_date, 
         geometry)

# filter out fires with no year
wildfires_clean %<>%
  filter(!is.na(year))

# save clean file as .geojson
st_write(wildfires_clean, "clean_data/wildfires_clean.geojson")
