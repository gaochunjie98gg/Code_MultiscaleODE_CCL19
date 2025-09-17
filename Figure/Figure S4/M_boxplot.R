# Load required packages -------------------------------------------------------
library(ggplot2)
library(dplyr)
library(ggsignif)
library(rstatix)
library(scales)
library(readxl)
library(tidyverse)
library(patchwork)

# Read data --------------------------------------------------------------------
data <- read_csv("cell_data.csv", col_types = cols(
  Group    = col_factor(),
  CellType = col_factor(),
  Day      = col_factor(),
  SampleID = col_integer(),
  Value    = col_double()
))

# Day labels for facet columns -------------------------------------------------
day_labels <- c("501"  = "Days 5",
                "1001" = "Days 10",
                "1501" = "Days 15",
                "2001" = "Days 20")

# Prepare data -----------------------------------------------------------------
# Select cell types to plot
selected_types <- c("M1", "M2", "NK")
plot_data <- data %>%
  filter(CellType %in% selected_types) %>%
  mutate(
    Group    = factor(Group,    levels = c("Control", "CCL19", "AntiPD1", "Combination")),
    CellType = factor(CellType, levels = selected_types)
  )

# Colour palettes --------------------------------------------------------------
group_colors <- c(
  "Control"     = "#E63946",  # red
  "CCL19"       = "#457B9D",  # blue
  "AntiPD1"     = "#2A9D8F",  # green
  "Combination" = "#7209B7"   # purple
)

cell_colors <- c(
  "NK" = "#ffdbdd",  # light red
  "M1" = "#c7c7ff",  # light blue
  "M2" = "#A5edff"   # light cyan
)

# Create background data for facet rows ----------------------------------------
background_data <- plot_data %>%
  distinct(CellType) %>%
  mutate(
    ymin = -Inf,
    ymax = Inf,
    xmin = -Inf,
    xmax = Inf
  )

# Build the plot ---------------------------------------------------------------
final_plot <- ggplot(
  plot_data,
  aes(x = Group, y = Value, fill = Group)
) +
  # Add light background for each cell-type row (repeated per day)
  geom_rect(
    data = background_data,
    aes(xmin = xmin, xmax = xmax, ymin = ymin, ymax = ymax),
    fill = rep(cell_colors, 4),
    alpha = 0.3,
    inherit.aes = FALSE
  ) +
  geom_violin(alpha = 0.6, width = 0.8, trim = FALSE) +
  geom_boxplot(width = 0.2, alpha = 0.8, outlier.shape = NA) +
  facet_grid(
    rows = vars(CellType),
    cols = vars(Day),
    scales = "free_y",
    labeller = labeller(Day = day_labels)
  ) +
  scale_fill_manual(values = group_colors) +
  labs(x = NULL, y = NULL) +
  theme(
    axis.ticks.length   = unit(-0.1, "cm"),
    panel.background    = element_blank(),
    axis.line.x         = element_line(color = "black", size = 0.5),
    axis.line.y         = element_line(color = "black", size = 0.5),
    axis.text.x         = element_blank(),
    axis.text.y         = element_text(size = 2, color = "black", family = "serif"),
    axis.ticks.x        = element_blank(),
    strip.background.x  = element_rect(fill = "#A2BAFD", color = "black"),
    strip.background.y  = element_rect(fill = "#A2BAFD", color = "black"),
    strip.text.x        = element_text(size = 14, face = "bold", color = "black"),
    strip.text.y        = element_text(
      size  = 14,
      angle = 0,
      face  = "bold",
      color = "black",
      margin = margin(r = 3)
    ),
    strip.placement     = "outside",
    panel.spacing       = unit(0.2, "lines"),
    legend.position     = "bottom",
    legend.text         = element_text(size = 12, family = "serif"),
    panel.border        = element_rect(color = "black", fill = NA)
  )

# Manually recolour right-hand facet strips ------------------------------------
library(gtable)
library(grid)

gt <- ggplotGrob(final_plot)
cell_colors1 <- c(
  "#c7c7ff",  # light blue
  "#A5edff",  # light cyan
  "#ffdbdd"   # light red
)

# Locate right-hand strips
strips <- gt$grobs[grep("strip-r", gt$layout$name)]

# Apply custom background colour to each strip
strips <- lapply(seq_along(strips), function(i) {
  strip <- strips[[i]]
  child <- strip$grobs[[1]]
  child$children[[1]]$gp$fill <- cell_colors1[i]
  strip$grobs[[1]] <- child
  strip
})

# Replace original strips with recoloured ones
gt$grobs[grep("strip-r", gt$layout$name)] <- strips

# Export -----------------------------------------------------------------------
grid.newpage()
grid.draw(gt)
ggsave("./plot/M_cell.eps", plot = gt, device = cairo_pdf, width = 10, height = 8)
