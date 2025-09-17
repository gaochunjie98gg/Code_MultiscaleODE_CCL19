% Clear workspace and command window
clear
clc

%% Data Loading Section
% Initialize storage matrix for tumor volumes
tumor_volumes = zeros(2800, 6);  

% Load data from 6 simulation files
for i = 1:6
    output_file = sprintf('Result/data_i=%d.dat', i);
    data = load(output_file);
    % Extract tumor volume data (column 10) and normalize by 8e7
    tumor_volumes(:,i) = data(1:2800, 10) / 8e7;  
end

%% Visualization Configuration
% Define color scheme for scenarios
colors = [0.2 0.2 0.2;          % Dark gray (Baseline)
          0.957 0.263 0.212;    % Vibrant red (CCL19-P)
          0.129 0.588 0.953;    % Gemstone blue (Anti-PD1-P)
          0.298 0.686 0.314;    % Fresh grass green (SDD)
          1.000 0.757 0.027;    % Sunny yellow (LFHD)
          0.612 0.153 0.690];   % Cool purple (HFLD)

% Scenario labels
scheme_labels = {'Baseline', 'CCL19-P', 'Anti-PD1-P', 'SDD', 'LFHD', 'HFLD'};

%% Plotting Section
% Create figure with white background
figure;
set(gcf, 'Position', [100 100 800 500], 'Color', 'w');

% Create time vector (0.01 day intervals for 28 days)
time = (0.01:0.01:28)';  

% Plot tumor volume trajectories
hold on;
plot_handles = zeros(1,6);  % Initialize handle array
for i = 1:6
    plot_handles(i) = plot(time, tumor_volumes(:,i),...
        'LineWidth', 1.5,...
        'Color', colors(i,:));
end
hold off;

% Configure axes
set(gca, 'FontSize', 12,...
         'Box', 'on',...
         'LineWidth', 1.2,...
         'XMinorTick', 'off',...
         'YMinorTick', 'off');
     
xlabel('Time (days)', 'FontSize', 14, 'FontWeight', 'bold');
ylabel('Tumor Volume (cm^3)', 'FontSize', 14, 'FontWeight', 'bold');
xlim([0 28]);  % Adjusted to match 28-day time vector
grid on;

% Add legend
legend(plot_handles, scheme_labels,...
       'Location', 'best',...
       'FontSize', 10,...
       'Box', 'off');

%% Export Figure
exportgraphics(gcf, './plots/drug_new_strategies_trajectories.eps',...
               'ContentType', 'vector',...
               'Resolution', 600);
