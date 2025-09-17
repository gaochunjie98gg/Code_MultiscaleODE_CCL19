clear
clc

% Load baseline data
file = sprintf('Result/data_i=1.dat');
dat = load(file);
Tumor_base = dat(2800,10); % Baseline tumor volume at day 28

tumor_volumes = zeros(5,1); % Initialize storage for treatment groups

% Load treatment group data (i=2 to 6)
for i = 2:6
    output_file = sprintf('Result/data_i=%d.dat', i);
    data = load(output_file);
    tumor_volumes(i-1) = data(2800, 10); % Store day 28 volume
end

% Calculate relative change
relative_ratio = (tumor_volumes - Tumor_base) / Tumor_base;

% Color scheme
colors = [0.957 0.263 0.212  % Vibrant red
          0.129 0.588 0.953   % Sapphire blue
          0.298 0.686 0.314   % Fresh green
          1.000 0.757 0.027   % Sunny yellow
          0.612 0.153 0.690]; % Royal purple

% Create bar plot
figure;
set(gcf,'Position',[100 100 500 300]);
labels = {'CCL19-P', 'Anti-PD1-P', 'SDD', 'LFHD', 'HFLD'};
hold on;

% Plot bars with specified colors
for i = 1:5
    bar(i, relative_ratio(i), 0.5, 'FaceColor', colors(i,:));
end
hold off;

% Configure axes
set(gca, 'XTick', 1:5, 'XTickLabel', labels,...
         'FontSize',12, 'Box','on', 'XTickLabelRotation', 15);
ylabel('Relative Change', 'FontSize',14);
ylim([-0.3 0.3]);
grid on;

% Add value labels
for i = 1:5
    if relative_ratio(i) < 0
        vertical_offset = -0.025;
    else
        vertical_offset = 0.02;
    end
    text(i, relative_ratio(i) + vertical_offset, sprintf('%.2f',relative_ratio(i)),...
         'HorizontalAlignment','center','FontSize',10);
end

% Export figure
exportgraphics(gcf, './plots/drug_new_strategies.eps', 'ContentType', 'vector');
