%% Initialize parameters  
Parameter();  % Load biomodel parameters  
global par    % Declare global parameters  

%% Pre-allocate storage  
group_names = {'Control', 'CCL19', 'AntiPD1', 'Combination'};  
time_data   = cell(4,1);     % Store time vectors for each group  
Cyto_data   = cell(4,9);     % 4 groups × 9 cytokines  
Drug_data   = cell(4,2);     % Store drug data  

%% Batch-process all experimental groups  
for Index = 1:4  
    % Load data file  
    data_file = fullfile('Data', [group_names{Index} '_data.dat']);  
    u = load(data_file);  

    % Store time vector (assumed identical across groups)  
    time_data{Index} = u(:,1);  

    % Extract state variables  
    D  = u(:,2);   Th = u(:,3);   Tr = u(:,4);   Tc = u(:,5);  
    N  = u(:,6);   M1 = u(:,7);   M2 = u(:,8);   A  = u(:,9);  
    C  = u(:,10);  X  = u(:,11);  Y  = u(:,12);  

    % Compute cytokine concentrations  
    Cyto_data{Index,1} = (par.deltaThI2*Th) / par.muI2;                                    % IL-2  
    Cyto_data{Index,2} = (par.deltaM2I10*C + par.deltaTrI10*Tr + par.deltaCI10*M2) / par.muI10;  % IL-10  
    Cyto_data{Index,3} = (par.deltaDI12*D + par.deltaM1I12*M1) / par.muI12;                % IL-12  
    Cyto_data{Index,4} = (par.deltaThTa*Th + par.deltaTcTa*Tc + par.deltaM1Ta*M1) / par.muTa;    % TNF-α  
    Cyto_data{Index,5} = (par.deltaThIg*Th + par.deltaTcIg*Tc) / par.muIg;                 % IFN-γ  
    Cyto_data{Index,6} = (par.deltaM2Tb*M2 + par.deltaTrTb*Tr + par.deltaCTb*C) / par.muTb;      % TGF-β  
    Cyto_data{Index,7} = (par.deltaMcC*C) / par.muMc;                                      % M-CSF  
    Cyto_data{Index,8} = X;                                                                % CCL19  
    Cyto_data{Index,9} = Y;                                                                % Anti-PD-1  
end  

%% Visualization settings  
cytokine_names = {'IL-2','IL-10','IL-12','TNF-\alpha','IFN-\gamma','TGF-\beta','M-CSF','CCL19','Anti-PD-1'};  
group_colors   = {[0 0.45 0.74], [0.85 0.33 0.1], [0.93 0.69 0.13], [0.49 0.18 0.56]};  % Blue, Orange, Gold, Purple  
line_styles    = {'-', '--', ':', '-.'};  

%% Create comprehensive panel  
figure('Position', [100, 100, 1400, 950], 'Name', 'Dynamics of Cytokines', 'Color', 'w');  

% Plot 9 cytokines  
for cytoID = 1:9  
    subplot(3,3,cytoID);  
    hold on;  

    for groupID = 1:4  
        plot(time_data{groupID}, Cyto_data{groupID,cytoID}, ...  
            'Color', group_colors{groupID}, ...  
            'LineStyle', line_styles{groupID}, ...  
            'LineWidth', 1.8, ...  
            'DisplayName', group_names{groupID});  
    end  

    xlabel('Time (days)', 'FontSize', 14, 'FontWeight', 'bold');  
    ylabel(cytokine_names{cytoID}, 'FontSize', 14, 'FontWeight', 'bold');  
    grid on;  
    axis tight;  

    if cytoID == 1  
        legend('Location', 'northwest', 'FontSize', 10, 'Box', 'off');  
    end  
end  

all_axes = findall(gcf, 'Type', 'axes');  

% Bottom horizontal legend  
legend_handle = legend([all_axes(1).Children(4:-1:1)], ...  
    group_names, ...  
    'Orientation', 'horizontal', ...  
    'FontSize', 12, ...  
    'FontName', 'Arial', ...  
    'Color', 'none', ...  
    'Box', 'off');  

set(legend_handle, ...  
    'Position', [0.3 0.01 0.8 0.05], ...  
    'NumColumns', 4);  

% Shift all subplots upward  
for ax = all_axes'  
    ax.Position(2) = ax.Position(2) + 0.01;  
end  

% Axis cosmetics  
set(all_axes, ...  
    'FontName', 'Arial', ...  
    'FontSize', 12, ...  
    'XColor', 'k', ...  
    'YColor', 'k', ...  
    'Box', 'on', ...  
    'LineWidth', 1.2);  

% Axis labels  
for ax = all_axes'  
    xlabel(ax, ax.XLabel.String, ...  
        'FontSize', 14, ...  
        'FontWeight', 'bold', ...  
        'Color', 'k');  
    ylabel(ax, ax.YLabel.String, ...  
        'FontSize', 14, ...  
        'FontWeight', 'bold', ...  
        'Color', 'k');  
end  

%% Export to EPS  
exportgraphics(gcf, './plots/Dynamics_cyto.eps', ...  
    'ContentType', 'vector', ...  
    'Resolution', 600);