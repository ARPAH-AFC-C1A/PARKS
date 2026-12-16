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
library(readxl)

setwd("/Users/tylermcdaniel/Library/CloudStorage/GoogleDrive-tylermc@stanford.edu/My Drive/ARPA-H/data/parks")

# parks
parks <- st_read("raw_data/Shapefiles/Parks.shp")

# clean names
parks_clean <- parks %>%
  clean_names()

# filter to open access parks
parks_clean %<>%
  filter(park_acces == 3)

# limit to vars of interest
parks_clean %<>%
  select(park_id, park_name,
         park_manag, park_est_d,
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
  select(park_id,
         geometry)

# save clean file as .geojson
st_write(service_areas_clean, "clean_data/service_areas_clean.geojson")


## summary statistics
# parks not in urban areas
table(is.na(parks$Park_Urban))

# 100 most populous cities updated annually
populous_cities <- read_xlsx("raw_data/Acreage_Park_System_Highlights_WEB_DATA_TABLES_City_Park_Facts_2026.xlsx", 
                            sheet = "City Population Stats",
                            skip = 5)

populous_cities %>% 
  filter(`City Name` %in% parks$Park_Urban)

# parks in 43 cities that matched, or 57 next highest park values (this is an approximation)
parks_urban <- parks %>%
  as.data.frame() %>%
  group_by(Park_Urban) %>%
  mutate(n = n()) %>%
  ungroup() 

parks_urban %<>%
  select(Park_Urban, n) %>%
  distinct() %>%
  arrange(desc(n))

# calculate share of parks in cities with top 100 parks 
parks_urban %<>%
  slice(1:100)

# number of parks
sum(parks_urban$n)
# percent
sum(parks_urban$n)/nrow(parks)

# number of parks outside top 100 
nrow(parks) -sum(parks_urban$n)

# percent
(nrow(parks) -sum(parks_urban$n))/nrow(parks)

  