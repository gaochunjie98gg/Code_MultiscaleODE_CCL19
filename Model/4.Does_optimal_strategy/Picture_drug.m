data = load('Result/data_6-5-1');

[Drug_A, Drug_B] = meshgrid(linspace(0,20.69*2,21), linspace(0,606.7*2,21));

figure('Position', [100 100 1000 350], 'Color', 'w')

% Create two different colormaps
% Left plot - Light color map
colors_light = [1 0.7 0.7;    % Light red
                1.0 0.95 0.95;   % Light yellow
                0.6 0.75 1];  % Light blue
custom_map_light = interp1(linspace(0,1,size(colors_light,1)), colors_light, linspace(0,1,256));

% Right plot - Original deep color map
colors_deep = [244 108 108;    % Red
               255 244 244;    % Yellow
               97  160 255]/255; % Blue
custom_map_deep = interp1(linspace(0,1,size(colors_deep,1)), colors_deep, linspace(0,1,256));

% ================= Left 3D surface (light colors) =================
subplot(1,2,1)
surf(Drug_A, Drug_B, data.PA', 'EdgeColor', 'none');
colormap(custom_map_light)
colorbar('Position',[0.47 0.22 0.02 0.5], 'FontSize', 12, 'Color', [0 0 0])

hold on
ax = gca;
ax.XLim=[0,41.38];
ax.YLim=[0,1213.4];
ax.ZLim=[-0.955,0];

% Add pentagram marker (using slightly lighter red)
plot3(20.69, 606.7, -0.575, 'p', 'MarkerSize', 12, ...
      'MarkerFaceColor', [0.9 0.2 0.2], 'MarkerEdgeColor', [0.4 0.4 0.4], ...
      'LineWidth', 1.2);

% Get axis limits
xlim = get(ax, 'XLim');
ylim = get(ax, 'YLim');
zlim = get(ax, 'ZLim');

% Draw bounding box lines (using lighter gray)
line_color = [0 0 0]; % Black

% Bottom frame lines
plot3([xlim(1) xlim(2) xlim(2) xlim(1) xlim(1)],...
      [ylim(1) ylim(1) ylim(2) ylim(2) ylim(1)],...
      [zlim(1) zlim(1) zlim(1) zlim(1) zlim(1)],...
      'Color', line_color, 'LineWidth', 1.0)

% Top frame lines
plot3( [xlim(1) xlim(1) xlim(2)  xlim(1) ],...
      [ ylim(1) ylim(2) ylim(2)  ylim(2) ],...
      [ zlim(2) zlim(2) zlim(2) zlim(2) ],...
      'Color', line_color, 'LineWidth', 1.0)

% Vertical edge lines
plot3( [xlim(2) xlim(2)  ],...
      [ ylim(2) ylim(2) ],...
      [ zlim(1) zlim(2) ],...
      'Color', line_color, 'LineWidth', 1.0)

% Axis settings (using standard black)
set(gca, 'FontName', 'Arial', 'FontSize', 12,...
         'LineWidth', 1.2, 'TickDir', 'in',...
         'XColor', [0 0 0], 'YColor', [0 0 0],...
         'ZColor', [0 0 0])
xlabel('CCL19 (nmol/L)', 'FontSize', 14, 'Color', [0 0 0], 'FontWeight','bold')
ylabel('Anti-PD-1 (nmol/L)', 'FontSize', 14, 'Color', [0 0 0], 'FontWeight','bold')
zlabel('P(\gamma_X,\gamma_Y)', 'FontSize', 14, 'Color', [0 0 0], 'FontWeight','bold')
title('Drug-free Regimen', 'FontSize', 14, 'Color', [0.3 0.3 0.3], 'FontWeight','bold')
view(60,30)
rotate3d on
grid on
set(gca, 'GridColor', [0.85 0.85 0.85], 'GridAlpha', 0.3) % Light grid

% ================= Right 3D surface (deep colors) =================
subplot(1,2,2)
surf(Drug_A, Drug_B, data.QA', 'EdgeColor', 'none');
colormap(gca, custom_map_deep)
colorbar('Position',[0.91 0.22 0.02 0.5], 'FontSize', 10, 'Color', [0 0 0])

hold on
ax = gca;
ax.XLim=[0,41.38];
ax.YLim=[0,1213.4];
ax.ZLim=[-0.89,1.4461];

% Add pentagram marker (using standard red)
plot3(20.69, 606.7, 0, 'p', 'MarkerSize', 12, ...
      'MarkerFaceColor', 'r', 'MarkerEdgeColor', 'k', 'LineWidth', 1.5);

% Get axis limits
xlim = get(ax, 'XLim');
ylim = get(ax, 'YLim');
zlim = get(ax, 'ZLim');

% Draw bounding box lines (using standard dark gray)
line_color = [0 0 0]; % Black

% Bottom frame lines
plot3([xlim(1) xlim(2) xlim(2) xlim(1) xlim(1)],...
      [ylim(1) ylim(1) ylim(2) ylim(2) ylim(1)],...
      [zlim(1) zlim(1) zlim(1) zlim(1) zlim(1)],...
      'Color', line_color, 'LineWidth', 1.2)

% Top frame lines
plot3( [xlim(1) xlim(1) xlim(2)  xlim(1) ],...
      [ ylim(1) ylim(2) ylim(2)  ylim(2) ],...
      [ zlim(2) zlim(2) zlim(2) zlim(2) ],...
      'Color', line_color, 'LineWidth', 1.2)

% Vertical edge lines
plot3( [xlim(2) xlim(2)  ],...
      [ ylim(2) ylim(2) ],...
      [ zlim(1) zlim(2) ],...
      'Color', line_color, 'LineWidth', 1.2)

% Axis settings (using standard black)
set(gca, 'FontName', 'Arial', 'FontSize', 12,...
         'LineWidth', 1.2, 'TickDir', 'in',...
         'XColor', [0 0 0], 'YColor', [0 0 0],...
         'ZColor', [0 0 0])
xlabel('CCL19 (nmol/L)', 'FontSize', 14, 'Color', [0 0 0], 'FontWeight','bold')
ylabel('Anti-PD-1 (nmol/L)', 'FontSize', 14, 'Color', [0 0 0], 'FontWeight','bold')
zlabel('P(\gamma_X,\gamma_Y)', 'FontSize', 14, 'Color', [0 0 0], 'FontWeight','bold')
title('Baseline Regimen', 'FontSize', 14, 'Color', [0 0 0], 'FontWeight','bold')
view(60, 30)
rotate3d on
grid on
set(gca, 'GridColor', [0.7 0.7 0.7], 'GridAlpha', 0.3) % Dark grid


exportgraphics(gcf, './plots/Drug_3D_6_6.eps', 'ContentType', 'vector');
