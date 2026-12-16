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

setwd("/Users/tylermcdaniel/Library/CloudStorage/GoogleDrive-tylermc@stanford.edu/My Drive/ARPA-H/data/parks")

# parks
parks <- st_read("raw_data/Shapefiles/Parks.shp")

# clean names
parks_clean <- parks %>%
  clean_names()

# limit to vars of interest
parks_clean %<>%
  select(, 
         geometry)



# save clean file as .geojson
st_write(parks_clean, "clean_data/parks_clean.geojson")


# service areas
service_areas <- st_read("raw_data/Shapefiles/AllServiceAreas.shp")


# clean names
service_areas_clean <- service_areas %>%
  clean_names()

# limit to vars of interest
service_areas_clean %<>%
  select(,
         geometry)

# save clean file as .geojson
st_write(service_areas_clean, "clean_data/service_areas_clean.geojson")

  