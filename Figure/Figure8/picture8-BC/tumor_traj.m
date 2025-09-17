clear
clc

%% Data loading section
tumor_volumes = zeros(3500, 6);  % Initialize storage matrix

for i = 1:6
    output_file = sprintf('Result/data_i=%d.dat', i);
    data = load(output_file);
    tumor_volumes(:,i) = data(1:3500, 10)/8e7;  % Scale tumor volume
end

%% Visualization configuration
% Enhanced color scheme
colors = [0.2 0.2 0.2
          0.957 0.263 0.212   % Vibrant red
          0.129 0.588 0.953    % Sapphire blue
          0.298 0.686 0.314    % Fresh green
          1.000 0.757 0.027   % Sunny yellow
          0.612 0.153 0.690]; % Royal purple

% Treatment labels
scheme_labels = {'Baseline', 'CCL19-P', 'Anti-PD1-P', 'SDD', 'LFHD', 'HFLD'};

%% Plotting section
figure;
set(gcf, 'Position', [100 100 800 500], 'Color', 'w'); 

hold on;
time = 0.01:0.01:35;  % Time axis (35 days)

% Plot curves
h = zeros(1,6);  % Preallocate handles
for i = 1:6
    h(i) = plot(time, tumor_volumes(:,i),...
                'LineWidth', 1.5,...
                'Color', colors(i,:));
end

% Axes settings
set(gca, 'FontSize', 12,...
         'Box', 'on',...
         'LineWidth', 1.2);
     
xlabel('Time (days)', 'FontSize', 14, 'FontWeight', 'bold');
ylabel('Tumor Volume (cm^3)', 'FontSize', 14, 'FontWeight', 'bold');
xlim([0 35]);
grid on;

% Add legend
legend(h, scheme_labels,...
       'Location', 'best',...
       'FontSize', 10,...
       'Box', 'off');

%% Export figure
exportgraphics(gcf, './plots/drug_new_strategies_traj1.eps',...
               'ContentType', 'vector',...
               'Resolution', 600);
