library(ggplot2)
library(survival)
library(survminer)
library(pROC)
library(dplyr)
library(tidyr)

# Read immune data and preprocess
data_immune <- read.csv("./data/immune_4-7.csv", header = FALSE)
names(data_immune) <- c('DC','TC','Tr','Th','M1','M2','NK',"PD_1","PD_L1","CCL19")
data_immune <- data_immune[,-8]  # Remove column 8 (PD_1)

# Define group names
group_name_label <- c("Control", "CCL19", "Anti-PD-1", "Combination")

# Read tumor volume data (assume each file contains 50 samples, columns represent time points)
data_list2 <- list(
  read.csv("./data/Control_tumor.csv", header = FALSE),  # Control group
  read.csv("./data/CCL19_tumor.csv", header = FALSE),    # CCL19 group
  read.csv("./data/AntiPD1_tumor.csv", header = FALSE),  # Anti-PD1 group
  read.csv("./data/Combination_tumor.csv", header = FALSE)  # Combination group
)

# Add group information to each dataset and convert to long format
plot_data <- lapply(1:4, function(i) {
  # Get current group data
  tumor_data <- data_list2[[i]]
  
  # Calculate grouping threshold (using median of last column V2000)
  median_val <- median(tumor_data[, ncol(tumor_data)])
  group <- ifelse(tumor_data[, ncol(tumor_data)] >= median_val, 0, 1)
  
  # Convert to long format (time series)
  long_data <- tumor_data %>%
    mutate(ID = row_number(),          # Add sample ID
           group = as.factor(group),   # Add group
           Treatment = group_name_label[i]) %>%  # Add treatment label
    pivot_longer(cols = -c(ID, group, Treatment), 
                 names_to = "time", 
                 values_to = "value") %>%
    mutate(time = as.numeric(gsub("V", "", time)))  # Convert time column to numeric
  
  return(long_data)
}) %>% bind_rows()  # Combine all group data


# Create unified plot
p <- ggplot(plot_data, aes(x = time, y = value, color = group, group = ID)) +
  geom_line() +
  scale_color_manual(values = c("#5cc3e8", "#e95f5c"), 
                     labels = c("High", "Low")) +
  labs(x = "Time (Days)", y = "Tumor Volume (mm³)", color = "Group") +
  facet_wrap(~ Treatment, ncol = 4) +  # Facet display for four groups
  theme_minimal() +
  scale_x_continuous(breaks = seq(0,2000,500), labels = seq(0,20,5)) +
  scale_y_continuous(limits = c(0,1.25e8), breaks = seq(0,1.25e8,0.25e8),
                     labels = seq(0,1.25,0.25)) +
  theme(
    panel.grid = element_blank(),
    axis.ticks.length = unit(-0.15, "cm"),
    axis.ticks = element_line(color = "black", size = 0.5),
    panel.background = element_rect(fill = "white"),
    axis.line.x = element_line(color = "black", size = 0.5),
    axis.line.y = element_line(color = "black", size = 0.5),
    axis.text.x = element_text(size = 12, color = "black"),
    axis.text.y = element_text(size = 12, color = "black"),
    axis.title.x = element_text(size = 14, color = "black", face = "bold"),
    axis.title.y = element_text(size = 14, color = "black", face = "bold"),
    legend.text = element_text(size = 14, color = "black"),
    legend.background = element_rect(fill = NA),
    strip.text = element_text(size = 14, color = "black")  # Facet title font
  )
p
# Save plot
ggsave("./plot/traj.eps", 
       plot = p, device = cairo_pdf, width = 10, height = 2.7)
