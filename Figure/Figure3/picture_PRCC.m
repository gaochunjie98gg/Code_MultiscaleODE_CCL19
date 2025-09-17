clear
clc

%% Load data
load ./Data/tumor-5-7-2.mat

%% Part 1: PRCC Bar Plot
% Generate example data
PRCC_var = {'\alpha_1','\alpha_2','K_P','\chi_{L{19}}','K_{L{19}}','Tc^*',...
    '\beta_c','C_{max}','\eta_{N,C}','\eta_{Tc,C}','\eta_{Th,C}','d_C','D_0','T_{40}','T_{80}','M_0'};

% Process tumor data
Mean_end = 5e5;
tumor1 = (tumor(1901,:) - Mean_end)/Mean_end;
y = tumor1;
y_var = 'PRCCs for Tumor Volume';
alpha1 = 0.05;
[prcc, sigs, sign_label] = PRCC(scaled_samples, y, 1, PRCC_var, alpha1, y_var);

prccValues = prcc;
significance = {'*', '*', '*', '*', '*', '*','*', '*', '*', '*', '*', '*', '*', ' ', '*', '*'}; % Significance markers

% Sort PRCC values
[sortedPRCC, sortIdx] = sort(prccValues, 'descend');
sortedParams = PRCC_var(sortIdx);
sortedSig = significance(sortIdx);

% Create color mapping
colors = zeros(length(sortedPRCC), 3);
for i = 1:length(sortedPRCC)
    if sortedPRCC(i) > 0
        colors(i,:) = [56, 101, 224]/255; % Dark blue
    else
        colors(i,:) = [108, 165, 244]/255; % Light blue
    end
end

%% Draw bar plot
figure('Position', [100 100 800 1000]);

% Part 1: PRCC Bar Plot
ax1 = axes('Position',[0.15 0.7 0.75 0.25]);

% Background layers
K = 0:1:17;
C = repmat(0.4, 1, 18);
C1 = repmat(0.2, 1, 18);
fill([K, fliplr(K)], [-C1, fliplr(C1)], [0.9 0.9 0.9], 'EdgeColor', 'none');
hold on
fill([K, fliplr(K)], [C1, fliplr(C)], [0.75 0.75 0.75], 'EdgeColor', 'none');
fill([K, fliplr(K)], [-C1, fliplr(-C)], [0.75 0.75 0.75], 'EdgeColor', 'none');

% Main bar plot
b = bar(sortedPRCC, 0.8, 'FaceColor', 'flat');
b.CData = colors;
set(gca, 'XTickLabel', sortedParams, 'XTick', 1:length(sortedParams),...
    'FontSize', 12, 'YGrid', 'on', 'XTickLabelRotation', 0, 'FontAngle', 'italic');

axis([0.4 16.6 -1 1]);

% Add significance markers
for i = 1:6
    yPos = sortedPRCC(i) + 0.001 * sortedPRCC(i);
    text(i, yPos, sortedSig{i}, 'HorizontalAlignment', 'center',...
        'FontSize', 15, 'FontWeight', 'bold', 'Color', 'k');
end
for i = 7:length(sortedPRCC)
    yPos = sortedPRCC(i) + 0.15 * sortedPRCC(i);
    text(i, yPos, sortedSig{i}, 'HorizontalAlignment', 'center',...
        'FontSize', 15, 'FontWeight', 'bold', 'Color', 'k');
end

ylabel('PRCC Value');
ylim([-1 1]);

%% Part 2: Scatter Plot Matrix
n = [7,9,13,5,12,10];
dat = scaled_samples(1:1000, n);
dat_label = {'\beta_c','\eta_{N,C}','D_0','K_{L{19}}','d_C','\eta_{Tc,C}'};

for plotNum = 1:6
    row = ceil(plotNum / 3);
    col = mod(plotNum-1, 3) + 1;
    
    % Position calculation
    left = 0.15 + (col-1)*0.3;
    bottom = 0.06 + (2-row)*0.32;
    subax = axes('Position', [left bottom 0.25 0.25]);
    
    % Data extraction
    x = dat(1:500, plotNum);
    y = log(tumor1(1:500));
    
    
    % Linear regression
    [p, S] = polyfit(x, y, 1);
    [y_fit, delta] = polyval(p, x, S);
    [x_sorted, idx] = sort(x);
       fill([x_sorted; flipud(x_sorted)],...
        [polyval(p, x_sorted)-delta(idx); flipud(polyval(p, x_sorted)+delta(idx))],...
        [179 224 255]/255, 'FaceAlpha', 0.3, 'EdgeColor', 'none');
    hold on
    scatter(x, y, 10, 'filled', 'color',[229 247 255]/255,'MarkerFaceAlpha', 0.6);
    
    plot(x_sorted, polyval(p, x_sorted), 'color', [143 143 143]/255,'LineWidth', 2);
    hold on
        % Scatter plot


    % Add correlation coefficients
    [pearson_r, p_value] = corr(x, y'); % Pearson correlation
    prcc_value = prcc(n(plotNum)); % Get original PRCC value

    text(0.05, 0.92, sprintf('PRCC= %.2f\nr = %.2f  p<0.001', prcc_value, pearson_r),...
        'Units', 'normalized', 'FontSize', 9,...
         'EdgeColor', 'none');
    
    % Formatting
    xlabel(dat_label{plotNum}, 'FontSize', 12, 'FontAngle', 'italic');
    set(gca, 'FontSize', 10, 'Box', 'on', 'LineWidth', 0.7);
    xlim([min(x), max(x)]);
    ylim([2, 6]);
end
exportgraphics(gcf, '.\plots\plot.eps', 'ContentType', 'vector');