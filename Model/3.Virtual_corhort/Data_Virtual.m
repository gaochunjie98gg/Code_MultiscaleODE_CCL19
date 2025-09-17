% Clear workspace and command window
clear
clc

% Declare global parameter variable
global par

% Number of samples
Sample = 50;

% Process each treatment group
for j = 1:4
    Index = j;
    % Assign group name based on index
    if Index == 1
        P = 'Control';
    elseif Index == 2
        P = 'CCL19';
    elseif Index == 3
        P = 'AntiPD1';
    elseif Index == 4
        P = 'Combination';
    end

    % Initialize matrices for storing cell type data
    eval([P '_DC = zeros(3001, Sample);']);
    eval([P '_TC = zeros(3001, Sample);']);
    eval([P '_Th = zeros(3001, Sample);']);
    eval([P '_Tr = zeros(3001, Sample);']);
    eval([P '_NK = zeros(3001, Sample);']);
    eval([P '_M1 = zeros(3001, Sample);']);
    eval([P '_M2 = zeros(3001, Sample);']);
    eval([P '_tumor = zeros(3001, Sample);']);
    eval([P '_CL19 = zeros(3001, Sample);']);
    eval([P '_PDL1 = zeros(3001, Sample);']);
    eval([P '_PD1 = zeros(3001, Sample);']);

    % Process each sample in the group
    for i = 1:Sample
        % Load sample data file
        QA = strcat('Sample/', P, '_data_', num2str(i), '.dat');
        Data = load(QA);
        
        % Extract cell type data from loaded file
        eval([P '_DC(:,i) = Data(:,2);']);     % Dendritic Cells
        eval([P '_TC(:,i) = Data(:,5);']);      % Cytotoxic T Cells
        eval([P '_Th(:,i) = Data(:,3);']);      % Helper T Cells
        eval([P '_Tr(:,i) = Data(:,4);']);      % Regulatory T Cells
        eval([P '_NK(:,i) = Data(:,6);']);      % Natural Killer Cells
        eval([P '_M1(:,i) = Data(:,7);']);      % M1 Macrophages
        eval([P '_M2(:,i) = Data(:,8);']);      % M2 Macrophages
        eval([P '_tumor(:,i) = Data(:,10);']);  % Tumor Burden
        
        % Calculate derived immune markers
        eval([P '_CL19(:,i) = (Data(:,11) + (par.deltaDC19*Data(:,2) + par.deltaCC19*Data(:,10))/par.muC19);']); % CCL19
        eval([P '_PDL1(:,i) = (par.rhoL*(Data(:,3) + Data(:,5) + par.epic*Data(:,10)));']); % PD-L1 expression
        eval([P '_PD1(:,i) = (par.rhoL.*(Data(:,3) + Data(:,5)));']); % PD-1 expression
    end
end

% Save tumor burden data to CSV files
csvwrite('Data/Control_tumor.csv', Control_tumor');
csvwrite('Data/CCL19_tumor.csv', CCL19_tumor');
csvwrite('Data/AntiPD1_tumor.csv', AntiPD1_tumor');
csvwrite('Data/Combination_tumor.csv', Combination_tumor');

% Define parameters for data organization
groups = {'Control', 'CCL19', 'AntiPD1', 'Combination'};
cellTypes = {'DC', 'TC', 'Th', 'Tr', 'NK', 'M1', 'M2'};
days = [501, 1001, 1501, 2001]; % Specific time points
Sample = 50;

% Initialize cell array for storing all cell data
dataCell = cell(4 * 7 * 4 * 50, 5);  % Columns: Group, CellType, Day, SampleID, Value
rowIdx = 1;

% Process all groups, cell types, samples, and time points
for g = 1:length(groups)
    group = groups{g};
    for ct = 1:length(cellTypes)
        cellType = cellTypes{ct};
        % Get data matrix for current cell type
        eval(sprintf('dataMatrix = %s_%s;', group, cellType));
        
        for sampleID = 1:Sample
            for d = 1:length(days)
                day = days(d);
                value = dataMatrix(day, sampleID);
                
                % Store data in cell array
                dataCell{rowIdx, 1} = group;
                dataCell{rowIdx, 2} = cellType;
                dataCell{rowIdx, 3} = day;
                dataCell{rowIdx, 4} = sampleID;
                dataCell{rowIdx, 5} = value;
                rowIdx = rowIdx + 1;
            end
        end
    end
end

% Convert to table and save as CSV
dataTable = cell2table(dataCell, 'VariableNames', {'Group', 'CellType', 'Day', 'SampleID', 'Value'});
writetable(dataTable, 'Data/cell_data_20t.csv');

% Extract final time point data for all groups
DC = [Control_DC(2001,:)'; CCL19_DC(2001,:)'; AntiPD1_DC(2001,:)'; Combination_DC(2001,:)'];
TC = [Control_TC(2001,:)'; CCL19_TC(2001,:)'; AntiPD1_TC(2001,:)'; Combination_TC(2001,:)'];
Tr = [Control_Tr(2001,:)'; CCL19_Tr(2001,:)'; AntiPD1_Tr(2001,:)'; Combination_Tr(2001,:)'];
Th = [Control_Th(2001,:)'; CCL19_Th(2001,:)'; AntiPD1_Th(2001,:)'; Combination_Th(2001,:)'];
M1 = [Control_M1(2001,:)'; CCL19_M1(2001,:)'; AntiPD1_M1(2001,:)'; Combination_M1(2001,:)'];
M2 = [Control_M2(2001,:)'; CCL19_M2(2001,:)'; AntiPD1_M2(2001,:)'; Combination_M2(2001,:)'];
NK = [Control_NK(2001,:)'; CCL19_NK(2001,:)'; AntiPD1_NK(2001,:)'; Combination_NK(2001,:)'];
Tumor = [Control_tumor(2001,:)'; CCL19_tumor(2001,:)'; AntiPD1_tumor(2001,:)'; Combination_tumor(2001,:)'];
CCL19 = [Control_CL19(2001,:)'; CCL19_CL19(2001,:)'; AntiPD1_CL19(2001,:)'; Combination_CL19(2001,:)'];
PD_L1 = [Control_PDL1(2001,:)'; CCL19_PDL1(2001,:)'; AntiPD1_PDL1(2001,:)'; Combination_PDL1(2001,:)'];
PD_1 = [Control_PD1(2001,:)'; CCL19_PD1(2001,:)'; AntiPD1_PD1(2001,:)'; Combination_PD1(2001,:)'];

% Combine all immune markers into single matrix
cs = [DC, TC, Tr, Th, M1, M2, NK, PD_1, PD_L1, CCL19];

% Save immune marker data to CSV
csvwrite('Data/immune_5-24.csv', cs);
