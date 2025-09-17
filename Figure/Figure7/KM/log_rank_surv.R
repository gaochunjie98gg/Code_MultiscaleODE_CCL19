# Load required packages
library(ggplot2)
library(survival)
library(survminer)
library(pROC)

# Read and prepare data
dat <- read.csv("./data/data_Combin_cbind_surv_6_4.csv", header = FALSE)
names(dat) <- c('DC','TC','Tr','Th','M1','M2','NK','PD_1','PD_L1','CCL19','Group','S_time','event')
dat$com <- (dat$CCL19 + dat$TC) / dat$PD_L1
dat$Group <- as.factor(dat$Group)

# Define processing function: dichotomise continuous variables via optimal ROC cut-off
process_data <- function(data){
  dat_log <- data
  for (i in c(1:10,14)) {
    roc_obj <- roc(data$event, data[,i])
    roc_coords <- coords(roc_obj, x = "all", 
                         ret = c("threshold", "sensitivity", "specificity", "tpr", "fpr"))
    roc_coords$youden <- roc_coords$sensitivity + roc_coords$specificity - 1
    best_cutoff_manual <- roc_coords$threshold[which.max(roc_coords$youden)]
    dat_log[,i] <- NA
    dat_log[,i][which(data[,i] < best_cutoff_manual)] <- 0
    dat_log[,i][which(data[,i] >= best_cutoff_manual)] <- 1
  }
  return(dat_log)
}

dat_log <- process_data(dat)

# Convert key variables to factors
dat_log$PD_L1 <- as.factor(dat_log$PD_L1)
dat_log$CCL19 <- as.factor(dat_log$CCL19)
dat_log$TC  <- as.factor(dat_log$TC)

### Overall survival analysis
fit1 <- survfit(Surv(S_time, event) ~ com,   data = dat_log)
fit2 <- survfit(Surv(S_time, event) ~ CCL19, data = dat_log)
fit3 <- survfit(Surv(S_time, event) ~ PD_L1, data = dat_log)
fit4 <- survfit(Surv(S_time, event) ~ TC,    data = dat_log)

# Custom theme for KM plots
custom_theme <- theme_bw() +
  theme(
    axis.ticks.length = unit(-0.15, "cm"),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, color = "black", family = "sans", face = "plain"),
    axis.title.y = element_text(size = 12, color = "black", family = "sans", face = "plain"),
    axis.text.x  = element_text(size = 12, color = "black", family = "sans"),
    axis.text.y  = element_text(size = 12, color = "black", family = "sans"),
    plot.title   = element_text(size = 14, color = "black", family = "sans", face = "bold")
  )

# Theme for risk table
risk_table_theme <- theme(
  axis.text.x  = element_text(size = 12, color = "black", family = "sans", face = "plain"),
  axis.title.x = element_text(size = 12, color = "black", family = "sans", face = "plain"),
  plot.title   = element_text(size = 12, color = "black", family = "sans", face = "plain")
)

# Generic function to create KM plots
create_km_plot <- function(fit, data, palette, legend_title, legend_labs) {
  ggsurvplot(
    fit,
    data = data,
    conf.int = TRUE,
    pval = TRUE,
    pval.coord = c(15, 0.8),
    palette = palette,
    risk.table = TRUE,
    risk.table.title = "Number at risk",
    risk.table.col = "strata",
    risk.table.y.text = FALSE,
    xlab = "Survival time (days)",
    ylab = "Survival probability",
    legend.title = legend_title,
    legend = c(0.15, 0.2),
    legend.labs = legend_labs,
    break.y.by = 0.1,
    xlim = c(0, 35),  # x-axis limited to 35 days
    ylim = c(0.1, 1),
    font.title   = c(14, "bold", "black"),
    font.x       = c(12, "plain", "black"),
    font.y       = c(12, "plain", "black"),
    font.tickslab= c(12, "plain", "black"),
    font.legend  = c(12, "plain", "black"),
    ggtheme = custom_theme,
    tables.theme = risk_table_theme,  # apply risk-table theme
    risk.table.height = 0.25  # adjust risk-table height
  )
}

# Create four KM plots
p1 <- create_km_plot(fit1, dat_log, c('#d15c85', '#8975ca'), "Joint Index", c("Low", "High"))
p2 <- create_km_plot(fit2, dat_log, c('#0099e5', '#7552cc'), "CCL19",     c("Low", "High"))
p3 <- create_km_plot(fit3, dat_log, c('#e13e61', '#2dde98'), "PD-L1",     c("Low", "High"))
p4 <- create_km_plot(fit4, dat_log, c('#f6a965', '#00b3c7'), "CTLs",      c("Low", "High"))

# Combine plots
splots <- list(p1, p2, p3, p4)
KM <- arrange_ggsurvplots(splots, print = FALSE, ncol = 4, nrow = 1)
KM

# Save figure
ggsave("./plot/KM_Com.eps", KM, width = 16, height = 6, device = cairo_pdf, fallback_resolution = 300)
