clear
clc

data_immune=csvread('Data/immune_4-7.csv');
% data_label={'DC','TC','Tr','Th','M1','M2','NK','PD_1','PD_L1','CCL19'};

data_immune_control=data_immune(1:50,:);
data_immune_CCL19=data_immune(51:100,:);
data_immune_AntiPD1=data_immune(101:150,:);
data_immune_Com=data_immune(151:200,:);

data_tumor_control=csvread('Data/Control_tumor.csv');
data_tumor_CCL19=csvread('Data/CCL19_tumor.csv');
data_tumor_AntiPD1=csvread('Data/AntiPD1_tumor.csv');
data_tumor_Com=csvread('Data/Combination_tumor.csv');

median_control=median(data_tumor_control(:,2001));
median_CCL19=median(data_tumor_CCL19(:,2001));
median_AntiPD1=median(data_tumor_AntiPD1(:,2001));
median_Com=median(data_tumor_Com(:,2001));

dat_con = (data_tumor_control(:,end) > median_control);
dat_con = double(dat_con);

dat_CCL19=(data_tumor_CCL19(:,end) > median_CCL19);
dat_CCL19 = double(dat_CCL19);

dat_AntiPD1=(data_tumor_AntiPD1(:,end) > median_AntiPD1);
dat_AntiPD1 = double(dat_AntiPD1);

dat_Com=(data_tumor_Com(:,end) > median_Com);
dat_Com = double(dat_Com);


figure1=figure('Position', [100, 100, 1600, 400],...      
       'Color', [1 1 1],...                      
       'PaperPositionMode', 'auto'); 
subplot(1,4,1);
Q_PDL1 = data_immune_control(:,9);
[X,Y,T,AUC] = perfcurve(dat_con,Q_PDL1,1);
curveHandle = plot(X, Y, 'Color', '#ef5734', 'LineWidth', 1.5); 
hold on;
plot(0:0.01:1, 0:0.01:1, 'k--', 'LineWidth', 1); 
axis([-0.05, 1.05, -0.05, 1.05]); 
xlabel('1-Specificity', 'FontSize', 12); 
ylabel('Sensitivity', 'FontSize', 12);   
title('Control', 'FontSize', 14,'FontWeight','bold');
aucLabel = strcat('PD-L1 AUC = ', num2str(AUC, '%.3f')); 
legend(curveHandle,{aucLabel}, 'Location', 'best');

subplot(1,4,2);
Q_PDL1_2= data_immune_CCL19(:,9);
Q_TC1=data_immune_CCL19(:,2);

[X2, Y2, T2, AUC2] = perfcurve(dat_CCL19, Q_PDL1_2, 1);
curveHandle2 = plot(X2, Y2, 'Color', '#85b7e2', 'LineWidth', 1.5);
hold on;
[X3, Y3, T3, AUC3] = perfcurve(dat_CCL19, -Q_TC1, 1);
curveHandle3 = plot(X3, Y3, 'Color', '#F781BF', 'LineWidth', 1.5);
hold on;
[X8, Y8, T8, AUC8] = perfcurve(dat_CCL19, -Q_TC1./Q_PDL1_2, 1);
curveHandle8 = plot(X8, Y8, 'Color', '#1cc7d0', 'LineWidth', 1.5);
hold on;
plot(0:0.01:1, 0:0.01:1, 'k--', 'LineWidth', 1);
axis([-0.05, 1.05, -0.05, 1.05]);
xlabel('1-Specificity', 'FontSize', 12);
ylabel('Sensitivity', 'FontSize', 12);
title('CCL19', 'FontSize', 14, 'FontWeight', 'bold', 'HorizontalAlignment', 'left');
aucLabel2 = strcat('PD-L1 AUC = ', num2str(AUC2, '%.3f'));
aucLabel3 = strcat('Tc     AUC = ', num2str(AUC3, '%.3f'));
aucLabel8 = sprintf('CTLs/PD-L1\n            AUC = %.3f', AUC8);
legend([curveHandle8,curveHandle2,curveHandle3], ...
    {aucLabel8,aucLabel2,aucLabel3}, 'Location', 'best');


subplot(1,4,3);
Q_PDL3 = data_immune_AntiPD1(:,9);
[X4,Y4,T4,AUC4] = perfcurve(dat_AntiPD1,Q_PDL3,1);
curveHandle4 = plot(X4, Y4, 'Color', '#ff1a6e', 'LineWidth', 1.5); 
hold on;
plot(0:0.01:1, 0:0.01:1, 'k--', 'LineWidth', 1); 
axis([-0.05, 1.05, -0.05, 1.05]); 
xlabel('1-Specificity', 'FontSize', 12); 
ylabel('Sensitivity', 'FontSize', 12);   
title('Anti-PD-1', 'FontSize', 14,'FontWeight','bold');
aucLabel4 = strcat('PD-L1 AUC = ', num2str(AUC4, '%.3f')); 
legend(curveHandle4,{aucLabel4}, 'Location', 'best');

subplot(1,4,4);
Q_PDL1_4= data_immune_Com(:,9);
Q_TC2=data_immune_CCL19(:,2);
Q_CCL19=data_immune_CCL19(:,end);

[X5, Y5, T5, AUC5] = perfcurve(dat_Com, Q_PDL1_4, 1);
curveHandle5 = plot(X5, Y5, 'Color', '#6cbc35', 'LineWidth', 1.5);
hold on;
[X6, Y6, T6, AUC6] = perfcurve(dat_Com, -Q_TC2, 1);
curveHandle6 = plot(X6, Y6, 'Color', '#d52685', 'LineWidth', 1.5);
hold on;
[X7, Y7, T7, AUC7] = perfcurve(dat_Com, Q_CCL19, 1);
curveHandle7 = plot(X7, Y7, 'Color', '#ae63e4', 'LineWidth', 1.5);
hold on;
[X9, Y9, T9, AUC9] = perfcurve(dat_Com, (Q_CCL19-Q_TC2)./Q_PDL1_4, 1);
curveHandle9 = plot(X9, Y9, 'Color', '#037ef3', 'LineWidth', 1.5);
hold on;
% [X10, Y10, T10, AUC10] = perfcurve(dat_Com, Q_CCL19+Q_PDL1_4, 1);
% curveHandle10 = plot(X10, Y10, 'Color', '#52565e', 'LineWidth', 1.5);
% hold on;
plot(0:0.01:1, 0:0.01:1, 'k--', 'LineWidth', 1);
axis([-0.05, 1.05, -0.05, 1.05]);
xlabel('1-Specificity', 'FontSize', 12);
ylabel('Sensitivity', 'FontSize', 12);
title('Combination', 'FontSize', 14, 'FontWeight', 'bold', 'HorizontalAlignment', 'left');

aucLabel6 = strcat('Tc      AUC = ', num2str(AUC6, '%.3f'));
aucLabel5 = strcat('PD-L1  AUC = ', num2str(AUC5, '%.3f'));
aucLabel7 = strcat('CCL19  AUC = ', num2str(AUC7, '%.3f'));
aucLabel9 = sprintf('(Tc+CCL19)/PD-L1\n          AUC = %.3f', AUC9);
% aucLabel10 = sprintf('CCL19+PD-L1\n          AUC = %.3f', AUC10);
legend([curveHandle9,curveHandle6,curveHandle5,curveHandle7],...
    {aucLabel9,aucLabel6,aucLabel5,aucLabel7}, 'Location', 'best');

exportfig(figure1,'./plot/ROC_plot.eps','color','cmyk','fontmode','scaled','fontsize',1 );
