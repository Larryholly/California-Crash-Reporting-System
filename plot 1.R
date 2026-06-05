library(sf)
library(dplyr)
library(ggplot2)
library(ggrepel)
library(viridis)


# Change this to your county name column:
name_col <- "NAME"   # e.g., "NAME" or "county"

map_labs <- map_data %>%
  mutate(.county = .data[[name_col]]) %>%
  slice_max(order_by = fatal_crashes, n = 12, with_ties = FALSE) %>%
  st_point_on_surface()  # safer than st_centroid for weird shapes

ggplot(map_data) +
  # county fill
  geom_sf(aes(fill = fatal_crashes), color = "white", linewidth = 0.25) +
  
  # state outline (subtle but helps)
  geom_sf(fill = NA, color = "grey20", linewidth = 0.6) +
  
  # labels (top 12 by fatal crashes)
  geom_label_repel(
    data = map_labs,
    aes(label = .county, geometry = geometry),
    stat = "sf_coordinates",
    size = 3,
    min.segment.length = 0,
    seed = 1
  ) +
  
  # better scale handling (no log1p in aes)
  scale_fill_viridis_c(
    option = "magma",
    trans = "log10",
    breaks = c(1, 3, 10, 30, 100, 300),
    labels = scales::comma
  ) +
  
  labs(
    title = "Fatal Traffic Crashes by County (CCRS)",
    subtitle = "Color scale is log10 to improve comparison; labels show top 12 counties",
    fill = "Fatal crashes"
  ) +
  
  coord_sf(datum = NA) +
  theme_minimal(base_size = 12) +
  theme(
    panel.grid = element_blank(),
    axis.text = element_blank(),
    axis.title = element_blank(),
    plot.title = element_text(face = "bold"),
    legend.position = c(0.88, 0.45),   # move legend inside
    legend.justification = c(1, 0.5),
    legend.background = element_rect(fill = "white", color = NA),
    legend.key.height = unit(10, "mm")
  )

