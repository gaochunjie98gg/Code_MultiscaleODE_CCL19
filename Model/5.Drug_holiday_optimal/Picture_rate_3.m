% Clear workspace and command window
clear
clc

% Load baseline tumor data (i=1)
file = sprintf('Result/data_i=1.dat');
dat = load(file);
Tumor_base = dat(2800, 10); % Tumor burden at day 2800 (baseline)

% Initialize tumor volume storage for scenarios
tumor_volumes = zeros(5,1); % Store tumor volumes for 5 scenarios

% Load tumor data for scenarios i=2 to 6
for i = 2:6
    output_file = sprintf('Result/data_i=%d.dat', i);
    data = load(output_file);
    tumor_volumes(i-1) = data(2800, 10); % Store tumor at same time point
end

% Calculate relative change compared to baseline
relative_ratio = (tumor_volumes - Tumor_base) / Tumor_base;

% Define color scheme for scenarios
colors = [0.957 0.263 0.212  % Vibrant red
          0.129 0.588 0.953   % Gemstone blue
          0.298 0.686 0.314   % Fresh grass green
          1.000 0.757 0.027   % Sunny yellow
          0.612 0.153 0.690]; % Cool purple

% Scenario labels
labels = {'CCL19-P', 'Anti-PD1-P', 'SDD', 'LFHD', 'HFLD'};

% Create figure
figure;
set(gcf, 'Position', [100 100 500 300]); % Set figure size

% Plot horizontal bars
hold on;
for i = 1:5
    h(i) = bar(i, relative_ratio(i), 0.5, 'FaceColor', colors(i, :));
end
hold off;

% Configure axes
set(gca, 'XTick', 1:5, 'XTickLabel', labels, 'FontSize', 12, 'Box', 'on');
xlabel('Scenario', 'FontSize', 14);
ylabel('Relative Change', 'FontSize', 14);
ylim([-0.3 0.3]); % Set y-axis limits

% Add value labels to bars
for i = 1:5
    if relative_ratio(i) < 0
        text(i, relative_ratio(i) - 0.025, sprintf('%.2f', relative_ratio(i)), ...
             'HorizontalAlignment', 'center', 'FontSize', 10);
    else
        text(i, relative_ratio(i) + 0.02, sprintf('%.2f', relative_ratio(i)), ...
             'HorizontalAlignment', 'center', 'FontSize', 10);
    end
end

% Add legend
legend(labels, 'Location', 'best', 'FontSize', 10);

% Export figure as EPS
exportgraphics(gcf, './plots/drug_new_strategies.eps', 'ContentType', 'vector');
