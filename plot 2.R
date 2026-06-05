
top10 <- top10 %>%
  mutate(rank = dense_rank(desc(fatal_crashes)),
         highlight = rank <= 3)

ggplot(top10, aes(x = fatal_crashes, y = NAME)) +
  geom_col(aes(alpha = highlight), width = 0.7, fill = "grey35") +
  scale_alpha_manual(values = c(`TRUE` = 1, `FALSE` = 0.5), guide = "none") +
  geom_text(aes(label = comma(fatal_crashes)), hjust = -0.1, size = 3.5) +
  scale_x_continuous(labels = comma, expand = expansion(mult = c(0, 0.08))) +
  labs(
    title = "Top 10 California Counties by Fatal Traffic Crashes (2025)",
    subtitle = "California Crash Reporting System (CCRS)",
    x = "Number of fatal crashes",
    y = NULL
  ) +
  theme_minimal(base_size = 12) +
  theme(
    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank(),
    plot.title = element_text(face = "bold")
  )

library(dplyr)
library(ggplot2)
library(scales)
library(forcats)

top10 <- top10 %>%
  mutate(
    rank = dense_rank(desc(fatal_crashes)),
    highlight = factor(rank <= 3, levels = c(TRUE, FALSE)),  # force factor
    NAME = fct_reorder(NAME, fatal_crashes)                  # order bars
  )

ggplot(top10, aes(x = fatal_crashes, y = NAME)) +
  geom_col(aes(alpha = highlight), width = 0.7, fill = "grey35") +
  scale_alpha_manual(values = c(`TRUE` = 1, `FALSE` = 0.5), guide = "none") +
  geom_text(aes(label = scales::comma(fatal_crashes)), hjust = -0.1, size = 3.5) +
  scale_x_continuous(labels = scales::comma, expand = expansion(mult = c(0, 0.08))) +
  labs(
    title = "Top 10 California Counties by Fatal Traffic Crashes (2025)",
    subtitle = "California Crash Reporting System (CCRS)",
    x = "Number of fatal crashes",
    y = NULL
  ) +
  theme_minimal(base_size = 12) +
  theme(
    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank(),
    plot.title = element_text(face = "bold")
  )
