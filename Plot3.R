library(readr)
library(dplyr)
library(sf)
library(ggplot2)
library(tigris)
library(janitor)
library(stringr)

# 1) Define "severe" (starter definition): fatal crashes only
severe_by_county <- crashes_data %>%
  filter(number_killed > 0) %>%
  count(county_code, name = "fatal_crashes") %>%
  mutate(
    # IMPORTANT: county FIPS is typically 3 digits (pad leading zeros)
    countyfp = str_pad(as.character(county_code), width = 3, pad = "0")
  )


# 2) Get California county boundaries + join
ca_counties <- tigris::counties(state = "CA", cb = TRUE, year = 2022) %>%
  st_transform(4326)

map_data <- ca_counties %>%
  left_join(severe_by_county, by = c("COUNTYFP" = "countyfp")) %>%
  mutate(fatal_crashes = ifelse(is.na(fatal_crashes), 0, fatal_crashes))


# 3) Choropleth map
ggplot(map_data) +
  geom_sf(aes(fill = log1p(fatal_crashes)), color = "white", linewidth = 0.2) +
  labs(
    title = "Fatal Traffic Crashes by County (CCRS)",
    subtitle = "Log scale used to improve comparison across counties",
    fill = "Fatal crashes (log scale)"
  ) +
  theme_minimal()
theme(
  panel.grid = element_blank(),
  axis.text = element_blank(),
  axis.title = element_blank()
)


#bar chart top 10 counties
top10 <- map_data %>%
  st_drop_geometry() %>%
  select(NAME, fatal_crashes) %>%
  arrange(desc(fatal_crashes)) %>%
  slice_head(n = 10)

ggplot(top10, aes(x = reorder(NAME, fatal_crashes), y = fatal_crashes)) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Top 10 California Counties by Fatal Traffic Crashes",
    subtitle = "California Crash Reporting System (CCRS)",
    x = "County",
    y = "Number of fatal crashes"
  ) +
  theme_minimal()