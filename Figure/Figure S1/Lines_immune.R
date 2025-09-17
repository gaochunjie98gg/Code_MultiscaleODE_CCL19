# load required packages
library(ggplot2)
library(reshape2)
library(cowplot)
library(dplyr)

# (optional) set working directory
# setwd("C:/Users/")

# helper: format y-axis labels in scientific notation
my_scientific <- function(x) {
  parse(text = gsub("e\\+*", " %*% 10^", scientific_format()(x)))
}

# helper: read a CSV file without header
read_data <- function(file) {
  read.csv(file, header = FALSE)
}

# read the four experimental data sets
control_data  <- read_data("./Data/Control_data.csv")
CCL19_data    <- read_data("./Data/CCL19_data.csv")
AntiPD1_data  <- read_data("./Data/AntiPD1_data.csv")
Combination_data <- read_data("./Data/Combination_data.csv")

# merge all data sets, assign consistent column names, and add group labels
data_rbind <- rbind(
  setNames(control_data,   c("ID",'DC','Th','Tr','Tc','NK','M1','M2',"A","C","CCL19","AntiPD1"))[1:9],
  setNames(CCL19_data,     c("ID",'DC','Th','Tr','Tc','NK','M1','M2',"A","C","CCL19","AntiPD1"))[1:9],
  setNames(AntiPD1_data,   c("ID",'DC','Th','Tr','Tc','NK','M1','M2',"A","C","CCL19","AntiPD1"))[1:9],
  setNames(Combination_data, c("ID",'DC','Th','Tr','Tc','NK','M1','M2',"A","C","CCL19","AntiPD1"))[1:9]
)
data_rbind$group <- rep(c("Control", "CCL19", "AntiPD1", "Combination"), each = 2001)

# generic function to draw line plots for each cell type
create_cell_plot <- function(data, y_var, y_breaks, y_labels, unit_text, y_limits = NULL) {
  p <- ggplot(data, aes(x = ID, y = .data[[y_var]], color = group)) +
    geom_line(linewidth = 0.8) +
    scale_color_manual(values = group_colors) +
    scale_y_continuous(breaks = y_breaks, labels = y_labels, limits = y_limits) +
    labs(x = NULL, y = NULL) +
    theme(
      axis.ticks.length  = unit(-0.1, "cm"),
      legend.position    = "none",
      panel.background   = element_blank(),
      axis.line.x        = element_line(color = "black", size = 0.5),
      axis.line.y        = element_line(color = "black", size = 0.5),
      axis.text.x        = element_text(size = 10, color = "black"),
      axis.text.y        = element_text(size = 10, color = "black"),
      panel.border       = element_rect(fill = NA, color = "black", size = 0.5),
      plot.margin        = unit(c(1, 0.2, 0.2, 1.2), "lines")
    ) +
    annotate("text", x = -Inf, y = Inf, label = unit_text,
             hjust = 1, vjust = 0, color = "black", size = 4) +
    coord_cartesian(clip = "off")
  return(p)
}

# color palette for the four groups
group_colors <- c(
  "Control"     = "#ff99cc",
  "CCL19"       = "#3C5488",
  "AntiPD1"     = "#00A087",
  "Combination" = "#E15759"
)

# create individual line plots for each cell population
p1 <- create_cell_plot(data_rbind, "DC",  seq(1e8, 1.2e9, 0.2e9), seq(0.1, 1.2, 0.2), expression(paste('\u00D7', 10^9)))
p2 <- create_cell_plot(data_rbind, "Th",  seq(1e8, 1.2e9, 0.2e9), seq(0.1, 1.2, 0.2), expression(paste('\u00D7', 10^9)), y_limits = c(4e8, 1.2e9))
p3 <- create_cell_plot(data_rbind, "Tc",  seq(0.4e9, 1.6e9, 0.4e9), seq(0.4, 1.6, 0.4), expression(paste('\u00D7', 10^9)))
p4 <- create_cell_plot(data_rbind, "Tr",  seq(1e9, 4e9, 1e9), c("1.0", "2.0", "3.0", "4.0"), expression(paste('\u00D7', 10^9)))

c1 <- create_cell_plot(data_rbind, "NK",  seq(1.4e7, 2e7, 0.2e7), seq(1.4, 2, 0.2), expression(paste('\u00D7', 10^7)), y_limits = c(1.4e7, 2e7))
c2 <- create_cell_plot(data_rbind, "M1",  seq(0, 3e8, 1e8), c("0", "1.0", "2.0", "3.0"), expression(paste('\u00D7', 10^8)), y_limits = c(0, 3e8))
c3 <- create_cell_plot(data_rbind, "M2",  seq(1e8, 3e8, 0.6e8), seq(1, 3, 0.6), expression(paste('\u00D7', 10^8)))
c4 <- create_cell_plot(data_rbind, "A",   seq(1e6, 1.7e6, 0.2e6), seq(1, 1.7, 0.2), expression(paste('\u00D7', 10^6)))

# build a dummy plot solely to extract the legend
legend_plot <- ggplot(data_rbind, aes(x = ID, y = NK, color = group)) +
  geom_line(linewidth = 0.8) +
  scale_color_manual(values = group_colors) +
  theme(legend.position = "bottom", legend.title = element_blank())
legend <- get_legend(legend_plot)

# assemble the eight small plots into two rows
top_row    <- plot_grid(p1, p2, p3, p4, nrow = 1)
bottom_row <- plot_grid(c1, c2, c3, c4, nrow = 1)
plot_grid  <- plot_grid(top_row, bottom_row, ncol = 1)

# add shared x- and y-axis titles
final_plot <- ggdraw(plot_grid) +
  draw_label("Time (days)", x = 0.5, y = 0.01, size = 12) +
  draw_label("Cell Density (cell)", x = 0.01, y = 0.5, angle = 90, size = 12)

# combine figure with legend
final_with_legend <- plot_grid(final_plot, legend, ncol = 1, rel_heights = c(9, 1))

# save final figure as an EPS file
ggsave("./PLOS_result/line_com2.eps", final_with_legend, width = 8, height = 4.5)
