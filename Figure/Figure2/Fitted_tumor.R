# Load required libraries
library(ggplot2)
library(reshape2)
library(cowplot)
library(scales)
library(Cairo)
library(grid)        
library(gridExtra)   

# Set working directory
#setwd("C:/Users")

# Define color palette for treatment groups
treatment_colors <- c(
  "Control" = "#ff99cc",
  "CCL19" = "#3C5488",
  "Anti.PD.1" = "#00A087",
  "Combination" = "#E64B35"
)

# Read model fitting data
datf <- read.csv("./Data/fitted3-31.csv", header = TRUE)

# Preprocess data
datf$Time <- seq(0, 20, 0.01)  # Create time sequence
datf[, 1:4] <- datf[, 1:4] / 8e7  # Normalize tumor volume

# Define experimental time points (days)
experimental_times <- c(0, 3, 8, 12, 15, 18, 19)
time_indices <- experimental_times * 100 + 1  # Convert to row indices

# Read experimental data and merge
experimental_data <- read.csv("./Data/data5D.csv", header = TRUE)
ctrl_baseline <- c(0, 3e5/8e7, 3e5/8e7, 3e5/8e7, 3e5/8e7)
experimental_data <- rbind(ctrl_baseline, experimental_data)

# CORRECTED: Add experimental data to main dataframe with consistent naming
datf$rControl <- NA
datf$rControl[time_indices] <- experimental_data$Ctrl

datf$rCCL19 <- NA
datf$rCCL19[time_indices] <- experimental_data$CCL19

# CORRECTED: Match column name to model data ("Anti.PD.1" -> "rAnti.PD.1")
datf$rAnti.PD.1 <- NA
datf$rAnti.PD.1[time_indices] <- experimental_data$Anti.PD.1

datf$rCombination <- NA
datf$rCombination[time_indices] <- experimental_data$Combined

# Function to calculate R-squared
calculate_r2 <- function(model_values, experimental_values) {
  ss_res <- sum((model_values - experimental_values)^2, na.rm = TRUE)
  ss_tot <- sum((model_values - mean(model_values, na.rm = TRUE))^2, na.rm = TRUE)
  1 - (ss_res / ss_tot)
}

# Function to create treatment plot
create_treatment_plot <- function(treatment, exp_column, color, title, r2_value) {
  ggplot(datf, aes(x = Time)) +
    # Model fit line
    geom_line(aes(y = .data[[treatment]], color = treatment), linewidth = 1) +
    # Experimental data points - use exp_column parameter
    geom_point(aes(y = .data[[exp_column]], color = treatment), 
               size = 3, alpha = 0.5) +
    # Aesthetics and scales
    scale_color_manual(values = color, labels = treatment) +
    scale_y_continuous(
      limits = c(0, 1.5),
      breaks = seq(0, 1.5, 0.3),
      expand = c(0, 0)
    ) +
    # Labels and titles
    labs(
      x = "Days",
      y = NULL,  # Will be added later
      color = ""
    ) +
    ggtitle(title) +
    # Theme customization
    theme(
      axis.ticks.length = unit(-0.15, "cm"),
      panel.background = element_blank(),
      legend.position = c(0.5, 0.95),
      legend.title = element_blank(),
      legend.text = element_text(size = 12, color = "black"),
      legend.background = element_blank(),
      axis.line = element_line(color = "black", size = 0.5),
      axis.text = element_text(size = 10, color = "black"),
      axis.title.x = element_text(size = 14, color = "black"),
      axis.title.y = element_blank(),
      panel.border = element_rect(fill = NA, color = "black", size = 0.5),
      plot.title = element_text(hjust = 0.5, face = "bold")
    ) +
    # R-squared annotation
    annotate("text", x = 10, y = 1.2, size = 4,
             label = sprintf("paste(italic(R^2) == \"%.2f\")", r2_value), 
             parse = TRUE)
}

# Calculate R-squared values
r2_control <- calculate_r2(datf$Control[time_indices], datf$rControl[time_indices])
r2_ccl19 <- calculate_r2(datf$CCL19[time_indices], datf$rCCL19[time_indices])
r2_anti_pd1 <- calculate_r2(datf$Anti.PD.1[time_indices], datf$rAnti.PD.1[time_indices])
r2_combo <- calculate_r2(datf$Combination[time_indices], datf$rCombination[time_indices])

# Create individual plots with CORRECTED experimental column names
p_control <- create_treatment_plot("Control", "rControl", treatment_colors[1], "(a) Control", r2_control)
p_ccl19 <- create_treatment_plot("CCL19", "rCCL19", treatment_colors[2], "(b) CCL19", r2_ccl19)
p_anti_pd1 <- create_treatment_plot("Anti.PD.1", "rAnti.PD.1", treatment_colors[3], "(c) Anti-PD-1", r2_anti_pd1)
p_combo <- create_treatment_plot("Combination", "rCombination", treatment_colors[4], "(d) Combination", r2_combo)

# Combine plots
combined_plot <- plot_grid(
  p_control, p_ccl19, p_anti_pd1, p_combo,
  nrow = 1,
  align = "h",
  axis = "tb"
)

# Add shared y-axis label
y_grob <- grid::textGrob(
  expression(paste("Tumor volume (", 10^3, " mm"^3, ")")),
  rot = 90, gp = grid::gpar(fontsize = 14)
)

# Arrange final plot
final_plot <- gridExtra::grid.arrange(
  gridExtra::arrangeGrob(combined_plot, left = y_grob)
)

# Save plot
ggsave(
  filename = "./PLOS_result/fitted.eps",
  plot = final_plot,
  device = cairo_pdf,
  width = 10,
  height = 3.5,
  dpi = 300
)
