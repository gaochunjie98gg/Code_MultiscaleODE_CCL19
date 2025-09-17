# Load extra required packages
library(flexmix)
library(reshape2)
library("ggsci")
library("gridExtra")
library(RColorBrewer)
library(ggpubr)
library(randomForest)
library(pROC)
library(ggplot2)
library(dplyr)
library(tidyr)
library(randomForest)
library(rfPermute)
library(tibble)
library(rfUtilities)

data_immune <- read.csv("./data/immune_4-7.csv", header = FALSE)
names(data_immune) <- c('DC','TC','Tr','Th','M1','M2','NK',"PD_1","PD_L1","CCL19")
data_immune<-data_immune[,-8]
group_name_label<-c("Control","CCL19","Anti-PD-1","Combination")

# Split data into four groups (50 rows per group)
data_list <- list(
  dat_Control = data_immune[1:50, ],
  dat_CCL19 = data_immune[51:100, ],
  dat_AntiPD1 = data_immune[101:150, ],
  dat_Com = data_immune[151:200, ]
)
data_nodrug<-read.csv("./data/Control_tumor.csv",header=F)
data_CCL19<-read.csv("./data/CCL19_tumor.csv",header=F)
data_AntiPD1<-read.csv("./data/AntiPD1_tumor.csv",header=F)
data_Com<-read.csv("./data/Combination_tumor.csv",header=F)

data_list2 <- list(
  data_nodrug ,
  data_CCL19 ,
  data_AntiPD1,
  data_Com
)
# Add grouping information for each dataset
for(i in 1:4){
  data <- data_list[[i]]
  data$ID <- seq(1, 50, 1)
  data$group <- NA
  
  # Use median of column 20 as grouping threshold
  median_val <- median(data_list2[[i]]$V2001)
  data$group[which(data_list2[[i]]$V2001 >= median_val)] <- 0
  data$group[which(data_list2[[i]]$V2001 < median_val)] <- 1
  data$group <- as.factor(data$group)
  
  data_list[[i]] <- data[,-10]
}

dat_log_list <- data_list


# Revised plotting function
plot_importance <-  function(rf_model, data, title,  bg_color = "#FFFFFF") {
  # Permutation test for significance
  set.seed(123)
  treat_perm <- rf.significance(rf_model, data, nperm = 99, ntree = 500)
  
  # Extract p-value and OOB error rate
  p_value <- as.numeric(treat_perm$pValue)
  oob_error <- round(rf_model$err.rate[nrow(rf_model$err.rate), "OOB"]*100, 1)
  
  # Use rfPermute for more accurate importance test
  set.seed(123)
  rf_perm <- rfPermute(group ~ ., data = data, ntree = 500, na.action = na.omit, nrep = 100)
  
  # Get variable importance results
  imp_data <- as.data.frame(importance(rf_perm))
  
  # Check actual column names
  print(colnames(imp_data))  # For debugging, check actual column names
  
  # Prepare plotting data - adjust according to actual column names
  plot_data <- imp_data %>% 
    rownames_to_column("Variable") %>% 
    mutate(
      # Adjust p-value column name according to actual output
      # May be 'MeanDecreaseGini.pval' or other names
      label = case_when(
        MeanDecreaseGini.pval < 0.001 ~ "***",
        MeanDecreaseGini.pval < 0.01 ~ "**",
        MeanDecreaseGini.pval < 0.05 ~ "*",
        TRUE ~ "×"
      ),
      group = ifelse(label == "×", "Non-Significant", "Significant"),
      # Use MeanDecreaseGini as importance measure
      Importance = MeanDecreaseGini
    ) %>% 
    arrange(Importance) %>% 
    mutate(Variable = factor(Variable, levels = Variable))
  
  fill_colors <- c("Non-Significant" = "#e95f5c", "Significant" = "#5cc3e8")
  
  # Create base plot
  p <- ggplot(plot_data, aes(x = Variable, y = Importance, fill = group)) +
    # Add background strip
    # theme(
    #   plot.background = element_rect(fill = bg_color, color = NA),
    #   panel.background = element_rect(fill = "transparent"),  # Set to transparent
    #   panel.grid = element_blank()
    # ) +
    # # 2. Add background color strip (use geom_rect instead of annotate)
    # geom_rect(
    #   xmin = -Inf, xmax = Inf,
    #   ymin = -Inf, ymax = Inf,
    #   fill = bg_color,
    #   alpha = 0.1  # Adjust transparency
    # ) +
    # Add bar chart
    geom_bar(stat = "identity", width = 0.7) +
    # Add significance markers
    geom_text(aes(y = Importance + max(Importance)*0.05, label = label), 
              size = 5, color = "black") +
    # Color and theme settings
    scale_fill_manual(values = fill_colors) +
    labs(x = "", y = "Mean Decrease Gini", 
         title = title,
         subtitle = paste0("p-value: ", round(p_value, 3), 
                           " | OOB Error: ", oob_error, "%")) +
    coord_flip() +
    theme_bw() +
    theme(axis.ticks.length=unit(-0.15,"cm"),
          panel.background = element_rect(fill = "white"),
          panel.grid.major.y = element_blank(),
          panel.grid.minor = element_blank(),
          panel.border = element_rect(color = "black", fill = NA, size = 0.8),
          axis.text.y = element_text(size = 12, color = "black", 
                                     face = ifelse(plot_data$group == "P<0.05", "bold", "plain")),
          axis.text.x = element_text(size = 12, color = "black"),
          axis.title = element_text(size = 14, color = "black"),
          plot.title = element_text(size = 14, face = "bold", hjust = 0.5, color = "black"),
          plot.subtitle = element_text(size = 10, hjust = 0.5),
          legend.position = "none"
    )
  
  return(p)
}

# Create plots for four datasets
bg_colors <- c("#F9CDBF", "#9FABCB", "#80D0C7", "#F3A1BF")  # Light background colors
plot_list <- list()

for (i in 1:4) {
  set.seed(123)
  rf_model <- randomForest(group ~ ., data = dat_log_list[[i]], 
                           ntree = 800, importance = TRUE)
  plot_list[[i]] <- plot_importance(
    rf_model, dat_log_list[[i]], 
    title = group_name_label[i],
    bg_color = bg_colors[i]
  )
}

# Create shared legend
legend_plot <- ggplot(data.frame(group = c("p<0.05", "p>0.05"),
                                 x = 1, y = 1), 
                      aes(x, y, fill = group)) +
  geom_bar(stat = "identity") +
  scale_fill_manual(values = c("p<0.05" = "#5cc3e8", "p>0.05" = "#e95f5c"),
                    name = "Sig.") +
  theme_minimal() +
  theme(legend.key.size = unit(0.3, "cm"),
        legend.text = element_text(size = 8,family="italic"),
        legend.title = element_text(size = 9, face = "bold"))

legend <- cowplot::get_legend(legend_plot)

# Combine plots (one row four columns + legend)
final_plot <- grid.arrange(
  arrangeGrob(grobs = plot_list, nrow = 1))                      
# Display plot
print(final_plot)
# Save plot
ggsave("./plot/RF_Regression_Importance_Class1.eps", final_plot, width = 14, height = 5,device = cairo_pdf, fallback_resolution = 300)
