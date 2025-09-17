%baseline value
% Control = 92204824.69;
% CCL19 = 51608268.76;
% Anti_PD1 = 68192305.01;
Com = 37694628.51;
name_title = {"Control", "CCL19", "Anti-PD-1", "Combination"};

for Index = 4:4
    if Index == 1
        NUM = Control; 
    elseif Index == 2
        NUM = CCL19; 
    elseif Index == 3
        NUM = Anti_PD1;    
    elseif Index == 4
        NUM = Com;  
    end
    
    str = strcat('Result/data_T4T8_', num2str(Index), '.mat');
    data = load(str);
    RV_tumor = (data.("Tumor") - NUM) / NUM;

    % Generate grid points for T4 and T8
    T4_values = linspace(0, 1.88e9*2, 20);
    T8_values = linspace(0, 9.39e8*2, 20);
    [T4_grid, T8_grid] = meshgrid(T4_values, T8_values);

    % Create custom colormap
    custom_colors = [102 204 255;    
                    246 231 248;     
                    255 102 153] / 255;

    % Generate smooth 256-level colormap
    L = linspace(0, 1, 256)';
    cmap = interp1([0 0.5 1], custom_colors, L);

    % Create figure
    figure('Position', [100 100 1200 450], 'Color', 'w')
    subplot(1,2,1)
    contourf(T4_grid, T8_grid, RV_tumor', 'EdgeColor', 'none');
    colormap(cmap);
    h = colorbar;
    h.Label.Color = [0 0 0];
    clim([-0.5, 0.6]);
    text(1.88e9, 9.39e8, "★", "FontSize", 20, "Color", [1 0.2 0.4]);
    hold on

    target_levels = -0.5:0.1:0.5;  

    % Contour lines for positive levels
    [C_pos, h_pos] = contour(T4_grid, T8_grid, RV_tumor', target_levels, ...
        'LineColor', [0.5 0.5 0.5], ...  
        'LineWidth', 1, ...
        'LineStyle', '-');

    % Add contour labels
    clabel(C_pos, h_pos, 'FontSize', 10, ...
        'Color', [0 0 0], ...      
        'LabelSpacing', 400, ...         
        'Margin', 2);                  

    % Axis formatting
    xlabel('Naive CD4+T Cells (T_{40})', 'FontSize', 14, 'FontWeight', 'bold', 'Color', [0 0 0]);
    ylabel('Naive CD8+T Cells (T_{80})', 'FontSize', 14, 'FontWeight', 'bold', 'Color', [0 0 0]);
    title(name_title(Index), 'FontSize', 14, 'FontWeight', 'bold', 'Color', [0 0 0]);
    ax = gca;
    ax.XAxis.Exponent = 9;
    ax.YAxis.Exponent = 9;
    set(ax, 'FontSize', 12, 'Layer', 'top', 'Color', [0 0 0]);

    hold off;
    
    str1 = strcat('Result/data_N0M0_', num2str(Index), '.mat');
    data1 = load(str1);
    RV_tumor1 = (data1.("Tumor") - NUM) / NUM;

    % Generate grid points for N0 and M0
    N0_values = linspace(0, 1.3e+6*2, 20);
    M0_values = linspace(0, 8e+7*2, 20);
    [N0_grid, M0_grid] = meshgrid(N0_values, M0_values);

    % Create custom colormap
    custom_colors = [102 204 255;    
                    246 231 248;     
                    255 102 153] / 255;

    % Generate smooth 256-level colormap
    L = linspace(0, 1, 256)';
    cmap = interp1([0 0.5 1], custom_colors, L);
    
    subplot(1,2,2)
    % Plot contour
    contourf(N0_grid, M0_grid, RV_tumor1', 'EdgeColor', 'none');
    colormap(cmap);
    h = colorbar;
    h.Label.Color = [0 0 0];
    clim([-0.9, 0.6]);
    hold on

    target_levels = -0.8:0.2:0.6;  

    % Contour lines for positive levels
    [C_pos, h_pos] = contour(N0_grid, M0_grid, RV_tumor1', target_levels, ...
        'LineColor', [0.6 0.6 0.6], ...  
        'LineWidth', 1, ...
        'LineStyle', '-');

    % Add contour labels
    clabel(C_pos, h_pos, 'FontSize', 10, ...
        'Color', [0 0 0], ...      
        'LabelSpacing', 450, ...         
        'Margin', 2);                  
    text(1.36e6, 8e7, "★", "FontSize", 20, "Color", [1 0.2 0.4]);

    % Axis formatting
    xlabel('Innate NK Cells (N_0)', 'FontSize', 14, 'FontWeight', 'bold', 'Color', [0 0 0]);
    ylabel('Innate Monocyte Cells (M_{0})', 'FontSize', 14, 'FontWeight', 'bold', 'Color', [0 0 0]);
    title(name_title(Index), 'FontSize', 14, 'FontWeight', 'bold', 'Color', [0 0 0]);
    ax = gca;
    ax.XAxis.Exponent = 6;
    ax.YAxis.Exponent = 8;
    set(ax, 'FontSize', 12, 'Layer', 'top', 'Color', [0 0 0]);

    hold off;
    
    exports = strcat('./plots/Naive_T4T8_', num2str(Index), '.eps');
    exportgraphics(gcf, exports, ...
        'ContentType', 'vector', ...       
        'Resolution', 600);                   
end
