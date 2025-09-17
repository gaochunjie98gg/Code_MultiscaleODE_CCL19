# Load required libraries
library(ggplot2)
library(dplyr)
library(ggsignif)
library(rstatix)
library(scales) 
library(readxl)
library(tidyverse)
library(patchwork)
library(ggpubr)
library(rstatix)
# Read CSV data with specified column types
data <- read_csv("cell_data.csv", col_types = cols(
  Group = col_factor(),
  CellType = col_factor(),
  Day = col_factor(),
  SampleID = col_integer(),
  Value = col_double()
))
# Filter data for only the last time point (Day 2001)
data1<-data[which(data$Day==2001),]


# Calculate median values for each group and cell type
median_values <- data1 %>%
  group_by(Group, CellType) %>% 
  summarise(Median = median(Value, na.rm = TRUE), .groups = "drop")  

# Define custom colors for treatment groups
group_colors <- c(
  "Control" = "#ff99cc",      
  "CCL19" = "#3C5488",      
  "AntiPD1" = "#2A9D8F",     
  "Combination" = "#E64B35"  
)
# Define cell type to analyze (T cells)
selected_types=c("TC")
# Prepare data for plotting
plot_data <- data1 %>% 
  filter(CellType %in% selected_types) %>%
  mutate(
    Group = factor(Group, levels = c("Control", "CCL19", "AntiPD1", "Combination")), 
    CellType = factor(CellType, levels = selected_types)
  ) %>%
  droplevels()  # Remove unused factor levels

# Define pairwise comparisons for statistical testing
comparisons <- list(
  c("AntiPD1", "Combination"),
  c("CCL19", "AntiPD1"),
  c("Control", "CCL19"),
  c("CCL19", "Combination"),
  c("Control", "AntiPD1"), 
  c("Control", "Combination")

)
# Perform Wilcoxon tests for each comparison
p_values <- sapply(comparisons, function(pair) {
  test_data <- plot_data %>% 
    filter(Group %in% pair) %>% 
    droplevels()
  wilcox.test(Value ~ Group, data = test_data)$p.value
}) 
# Create significance labels based on p-values
signif_labels <- case_when(
  p_values < 0.001 ~ "***",
  p_values < 0.01 ~ "**",
  p_values < 0.05 ~ "*",
  TRUE ~ "ns"
)
# Create plot for T cells
p1<-ggplot(plot_data, aes(x = Group, y = Value, fill = Group)) +
  geom_jitter(aes(color = Group), width = 0.1, alpha = 0.5) +
  geom_violin(alpha = 0.6, width = 0.8, trim = FALSE) +
  geom_boxplot(width = 0.2, alpha = 0.8, outlier.shape = NA) +
  scale_y_continuous(limits=c(0,6e9),breaks=seq(0,6e9,1.5e9),
                     labels =seq(0,6,1.5))+
  scale_color_manual(values = group_colors) +
  scale_fill_manual(values = group_colors) +
   geom_signif(
    comparisons = comparisons,
    annotations = signif_labels,
    y_position = max(plot_data$Value) * c(1,1.1,1.22,1.28,1.4,1.52), 
    tip_length = 0.01,
    vjust = 0,
    textsize = 3,
    color = "black"
  ) +
  theme(axis.ticks.length = unit(-0.1,"cm"),
        panel.background = element_blank(),
         axis.text.x = element_blank(),
        axis.text.y = element_text(size = 12, color = "black", family = "serif"),
        axis.ticks.x = element_blank(),
        legend.position = "none",
        legend.text = element_text(size = 12, family = "serif"),
        panel.border = element_rect(color = "black", fill = NA))+
annotate("text",
         x = -Inf, y = Inf,  
         label = expression(paste('\u00D7',10^9)), 
         hjust = 1, vjust =0,  
         color = "black", size =3.5
) +
  coord_cartesian(clip = "off") + 
  theme(
    plot.margin = unit(c(1, 0.2, 0.2, 1.2), "lines")  )


p1

selected_types=c("Th")
plot_data <- data1 %>% 
  filter(CellType %in% selected_types) %>%
  mutate(
    Group = factor(Group, levels = c("Control", "CCL19", "AntiPD1", "Combination")),  
    CellType = factor(CellType, levels = selected_types)
  ) %>%
  droplevels()  
comparisons <- list(
  c("Control", "CCL19"),
   c("CCL19", "AntiPD1"),
  c("AntiPD1", "Combination"),
  c("CCL19", "Combination"),
  c("Control", "AntiPD1"), 
  c("Control", "Combination")
  
)
p_values <- sapply(comparisons, function(pair) {
  test_data <- plot_data %>% 
    filter(Group %in% pair) %>% 
    droplevels()
  wilcox.test(Value ~ Group, data = test_data)$p.value
}) 

signif_labels <- case_when(
  p_values < 0.001 ~ "***",
  p_values < 0.01 ~ "**",
  p_values < 0.05 ~ "*",
  TRUE ~ "ns"
)
p2<-ggplot(plot_data, aes(x = Group, y = Value, fill = Group)) +
  geom_jitter(aes(color = Group), width = 0.1, alpha = 0.5) +
  geom_violin(alpha = 0.6, width = 0.8, trim = FALSE) +
  geom_boxplot(width = 0.2, alpha = 0.8, outlier.shape = NA) +
  scale_y_continuous(limits=c(0,2e9),breaks=seq(0,2e9,0.5e9),
                     labels =seq(0,2,0.5))+
  scale_color_manual(values = group_colors) +
  scale_fill_manual(values = group_colors) +
   geom_signif(
    comparisons = comparisons,
    annotations = signif_labels,
    y_position = max(plot_data$Value) * c(0.70, 1.05, 1.15, 1.3, 1.45, 1.6),
    tip_length = 0.01,
    vjust = 0.5,
    textsize = 3,
    color = "black"
  ) +
  labs(x = NULL, y = NULL) +
  theme(axis.ticks.length = unit(-0.1,"cm"),
        panel.background = element_blank(),
        axis.text.x = element_blank(),
        axis.text.y = element_text(size = 12, color = "black", family = "serif"),
        axis.ticks.x = element_blank(),
        legend.position = "none",
        legend.text = element_text(size = 12, family = "serif"),
        panel.border = element_rect(color = "black", fill = NA))+
  annotate("text",
           x = -Inf, y = Inf,  
           label = expression(paste('\u00D7',10^9)), 
           hjust = 1, vjust =0,  
           color = "black", size =3.5
  ) +
  coord_cartesian(clip = "off") + 
  theme(
    plot.margin = unit(c(1, 0.2, 0.2, 1.2), "lines")  )
p2



selected_types=c("Tr")
plot_data <- data1 %>% 
  filter(CellType %in% selected_types) %>%
  mutate(
    Group = factor(Group, levels = c("Control", "CCL19", "AntiPD1", "Combination")),  
    CellType = factor(CellType, levels = selected_types)
  ) %>%
  droplevels() 
comparisons <- list(
  c("Control", "CCL19"),
  c("CCL19", "AntiPD1"),
  c("AntiPD1", "Combination"),
  c("CCL19", "Combination"),
  c("Control", "AntiPD1"), 
  c("Control", "Combination")
  
)
p_values <- sapply(comparisons, function(pair) {
  test_data <- plot_data %>% 
    filter(Group %in% pair) %>% 
    droplevels()
  wilcox.test(Value ~ Group, data = test_data)$p.value
}) 

signif_labels <- case_when(
  p_values < 0.001 ~ "***",
  p_values < 0.01 ~ "**",
  p_values < 0.05 ~ "*",
  TRUE ~ "ns"
)
p3<-ggplot(plot_data, aes(x = Group, y = Value, fill = Group)) +
  geom_jitter(aes(color = Group), width = 0.1, alpha = 0.5) +
  geom_violin(alpha = 0.6, width = 0.8, trim = FALSE) +
  geom_boxplot(width = 0.2, alpha = 0.8, outlier.shape = NA) +
  scale_y_continuous(limits=c(0,1.6e10),breaks=seq(0,1.6e10,0.5e10),
                     labels =seq(0,1.6,0.5))+
  scale_color_manual(values = group_colors) +
  scale_fill_manual(values = group_colors) +
  geom_signif(
    comparisons = comparisons,
    annotations = signif_labels,
    y_position = max(plot_data$Value) * c(1.25, 1.18, 1.15, 1.3, 1.42, 1.54), 
    tip_length = 0.01,
    vjust = 0,
    textsize = 3,
    color = "black"
  ) +
  labs(x = NULL, y = NULL) +
  theme(axis.ticks.length = unit(-0.1,"cm"),
        panel.background = element_blank(),
        axis.text.x = element_blank(),
        axis.text.y = element_text(size = 12, color = "black", family = "serif"),
        axis.ticks.x = element_blank(),
        legend.position = "none",
        legend.text = element_text(size = 12, family = "serif"),
        panel.border = element_rect(color = "black", fill = NA))+
  annotate("text",
           x = -Inf, y = Inf,  
           label = expression(paste('\u00D7',10^10)), 
           hjust = 1, vjust =0,  
           color = "black", size =3.5
  ) +
  coord_cartesian(clip = "off") + 
  theme(
    plot.margin = unit(c(1, 0.2, 0.2, 1.2), "lines")  )
p3


selected_types=c("M1")
plot_data <- data1 %>% 
  filter(CellType %in% selected_types) %>%
  mutate(
    Group = factor(Group, levels = c("Control", "CCL19", "AntiPD1", "Combination")), 
    CellType = factor(CellType, levels = selected_types)
  ) %>%
  droplevels()  
comparisons <- list(
  c("Control", "CCL19"),
  c("CCL19", "AntiPD1"),
  c("AntiPD1", "Combination"),
  c("CCL19", "Combination"),
  c("Control", "AntiPD1"), 
  c("Control", "Combination")
  
)
p_values <- sapply(comparisons, function(pair) {
  test_data <- plot_data %>% 
    filter(Group %in% pair) %>% 
    droplevels()
  wilcox.test(Value ~ Group, data = test_data)$p.value
}) 

signif_labels <- case_when(
  p_values < 0.001 ~ "***",
  p_values < 0.01 ~ "**",
  p_values < 0.05 ~ "*",
  TRUE ~ "ns"
)
p4<-ggplot(plot_data, aes(x = Group, y = Value, fill = Group)) +
  geom_jitter(aes(color = Group), width = 0.1, alpha = 0.5) +
  geom_violin(alpha = 0.6, width = 0.8, trim = FALSE) +
  geom_boxplot(width = 0.2, alpha = 0.8, outlier.shape = NA) +
  scale_y_continuous(limits=c(0,1.6e8),breaks=seq(0,1.6e8,0.4e8),
                     labels =seq(0,1.6,0.4))+
  scale_color_manual(values = group_colors) +
  scale_fill_manual(values = group_colors) +
  geom_signif(
    comparisons = comparisons,
    annotations = signif_labels,
    y_position = max(plot_data$Value) * c(1.12, 1.18, 1.15, 1.3, 1.4, 1.52), 
    tip_length = 0.01,
    vjust = 0.1,
    textsize = 3,
    color = "black"
  ) +
  labs(x = NULL, y = NULL) +
  theme(axis.ticks.length = unit(-0.1,"cm"),
        panel.background = element_blank(),
        axis.text.x = element_blank(),
        axis.text.y = element_text(size = 12, color = "black", family = "serif"),
        axis.ticks.x = element_blank(),
        legend.position = "none",
        legend.text = element_text(size = 12, family = "serif"),
        panel.border = element_rect(color = "black", fill = NA))+
  annotate("text",
           x = -Inf, y = Inf,  
           label = expression(paste('\u00D7',10^8)), 
           hjust = 1, vjust =0,  
           color = "black", size =3.5
  ) +
  coord_cartesian(clip = "off") + 
  theme(
    plot.margin = unit(c(1, 0.2, 0.2, 1.2), "lines")  )
p4


selected_types=c("M2")
plot_data <- data1 %>% 
  filter(CellType %in% selected_types) %>%
  mutate(
    Group = factor(Group, levels = c("Control", "CCL19", "AntiPD1", "Combination")),  
    CellType = factor(CellType, levels = selected_types)
  ) %>%
  droplevels()  
comparisons <- list(
  c("Control", "CCL19"),
  c("CCL19", "AntiPD1"),
  c("AntiPD1", "Combination"),
  c("CCL19", "Combination"),
  c("Control", "AntiPD1"), 
  c("Control", "Combination")
  
)
p_values <- sapply(comparisons, function(pair) {
  test_data <- plot_data %>% 
    filter(Group %in% pair) %>% 
    droplevels()
  wilcox.test(Value ~ Group, data = test_data)$p.value
}) 

signif_labels <- case_when(
  p_values < 0.001 ~ "***",
  p_values < 0.01 ~ "**",
  p_values < 0.05 ~ "*",
  TRUE ~ "ns"
)
p5<-ggplot(plot_data, aes(x = Group, y = Value, fill = Group)) +
  geom_jitter(aes(color = Group), width = 0.1, alpha = 0.5) +
  geom_violin(alpha = 0.6, width = 0.8, trim = FALSE) +
  geom_boxplot(width = 0.2, alpha = 0.8, outlier.shape = NA) +
  scale_y_continuous(limits=c(0,8.5e8),breaks=seq(0,8.5e8,2e8),
                     labels =seq(0,8.5,2))+
  scale_color_manual(values = group_colors) +
  scale_fill_manual(values = group_colors) +
   geom_signif(
    comparisons = comparisons,
    annotations = signif_labels,
    y_position = max(plot_data$Value) * c(1.25, 1.2, 1.25, 1.36, 1.46, 1.56), 
    tip_length = 0.01,
    vjust = 0,
    textsize = 3,
    color = "black"
  ) +
  labs(x = NULL, y = NULL) +
  theme(axis.ticks.length = unit(-0.1,"cm"),
        panel.background = element_blank(),
        axis.text.x = element_blank(),
        axis.text.y = element_text(size = 12, color = "black", family = "serif"),
        axis.ticks.x = element_blank(),
        legend.position = "none",
        legend.text = element_text(size = 12, family = "serif"),
        panel.border = element_rect(color = "black", fill = NA))+
  annotate("text",
           x = -Inf, y = Inf,  
           label = expression(paste('\u00D7',10^8)), 
           hjust = 1, vjust =0,  
           color = "black", size =3.5
  ) +
  coord_cartesian(clip = "off") + 
  theme(
    plot.margin = unit(c(1, 0.2, 0.2, 1.2), "lines")  )
p5


selected_types=c("NK")
plot_data <- data1 %>% 
  filter(CellType %in% selected_types) %>%
  mutate(
    Group = factor(Group, levels = c("Control", "CCL19", "AntiPD1", "Combination")),  
    CellType = factor(CellType, levels = selected_types)
  ) %>%
  droplevels()  
comparisons <- list(
  c("Control", "CCL19"),
  c("CCL19", "AntiPD1"),
  c("AntiPD1", "Combination"),
  c("CCL19", "Combination"),
  c("Control", "AntiPD1"), 
  c("Control", "Combination")
  
)
p_values <- sapply(comparisons, function(pair) {
  test_data <- plot_data %>% 
    filter(Group %in% pair) %>% 
    droplevels()
  wilcox.test(Value ~ Group, data = test_data)$p.value
}) 

signif_labels <- case_when(
  p_values < 0.001 ~ "***",
  p_values < 0.01 ~ "**",
  p_values < 0.05 ~ "*",
  TRUE ~ "ns"
)
p6<-ggplot(plot_data, aes(x = Group, y = Value, fill = Group)) +
  geom_jitter(aes(color = Group), width = 0.1, alpha = 0.5) +
  geom_violin(alpha = 0.6, width = 0.8, trim = FALSE) +
  geom_boxplot(width = 0.2, alpha = 0.8, outlier.shape = NA) +
  scale_y_continuous(limits=c(1.2e7,1.9e7),breaks=seq(1.2e7,1.9e7,0.2e7),
                     labels =seq(1.2,1.9,0.2))+
  scale_color_manual(values = group_colors) +
  scale_fill_manual(values = group_colors) +
  # 添加显著性标注
  geom_signif(
    comparisons = comparisons,
    annotations = signif_labels,
    y_position = max(plot_data$Value) * c(0.995, 1.03, 1.04, 1.08, 1.125, 1.17), 
    tip_length = 0.01,
    vjust = 0,
    textsize = 3,
    color = "black"
  ) +
  labs(x = NULL, y = NULL) +
  theme(axis.ticks.length = unit(-0.1,"cm"),
        panel.background = element_blank(),
        axis.text.x = element_blank(),
        axis.text.y = element_text(size = 12, color = "black", family = "serif"),
        axis.ticks.x = element_blank(),
        legend.position = "none",
        legend.text = element_text(size = 12, family = "serif"),
        panel.border = element_rect(color = "black", fill = NA))+
  annotate("text",
           x = -Inf, y = Inf,  
           label = expression(paste('\u00D7',10^7)), 
           hjust = 1, vjust =0,  
           color = "black", size =3.5
  ) +
  coord_cartesian(clip = "off") + 
  theme(
    plot.margin = unit(c(1, 0.2, 0.2, 1.2), "lines")  )
p6
plots<-list(p1,p2,p3,p4,p5,p6)
final_plot <- wrap_plots(plots, nrow = 2, ncol = 3) +
  plot_layout(guides = "collect") +
  plot_annotation(
    theme = theme(
      plot.title = element_text(hjust = 0.5, size = 14, face = "bold", family = "serif"),
      plot.margin = margin(1, 1, 1, 1, "cm")
    )
  )


legend_plot <-ggplot(plot_data, aes(x = Group, y = Value, fill = Group)) +
  geom_jitter(aes(color = Group), width = 0.1, alpha = 0.5) +
  geom_violin(alpha = 0.6, width = 0.8, trim = FALSE) +
  geom_boxplot(width = 0.2, alpha = 0.8, outlier.shape = NA) +
  scale_color_manual(values = group_colors) +
  scale_fill_manual(values = group_colors)+
  labs(fill=NULL,color=NULL)+
  theme(
    legend.position = "bottom",
    legend.text = element_text(
      size = 14,              
      margin = margin(r = 15)  
    ),
    legend.spacing.x = unit(1, "cm"),  
    legend.margin = margin(t = 15) )    
legend_plot
legend <- get_legend(legend_plot)
final_plot <- wrap_plots(plots, nrow = 2, ncol = 3) / 
  legend +
  plot_layout(
    heights = c(10, 0.8), 
    guides = "collect"
  ) &
  theme(legend.position = "none")  
final_plot
ggsave("./plot/immune_boxplot1.eps",plot = final_plot,device = cairo_pdf, width = 9, height = 6)
