function main_function1()
    % Set random seed for reproducibility
    rng(0);
    
    % Experimental data (tumor volume measurements)
    data_x = [3, 8, 12, 15, 18, 19];
    data_y = [0.00332*8e7, 0.09844*8e7, 0.37696*8e7, 0.59893*8e7, 0.96786*8e7, 1.14315*8e7];
    
    % Number of LHS samples
    n = 10000;
    
    % Number of parameters to sample (removed 2 parameters)
    num_params = 35;
    
    % Generate LHS samples
    S = lhsdesign(n, num_params);
    
    % Parameter ranges definition (removed KMI12 and KMTb)
    param_ranges = [
        2e-5, 6e-5;        % S1: par.alpha1 
        25, 75;             % S2: par.KP 
        1, 3;               % S3: par.LThI12 
        0.15, 0.45;         % S4: par.KI12 
        0.15, 0.45;         % S5: par.K10Th 
        1.25, 3.75;         % S6: par.KbetaTh 
        0.1, 0.3;           % S7: par.lambdaThI2 
        2, 6;               % S8: par.K2 
        0.1, 0.3;           % S9: par.dTh 
        0.03405, 0.10215;   % S10: par.KTbeta 
        0.025, 0.075;       % S11: par.KIgammaTr
        0.625, 1.875;       % S12: par.lambdaTcI12 
        0.5, 1.5;           % S13: par.KI10Tc 
        0.5, 1.5;           % S14: par.KTbetaTc 
        0.5, 1.5;           % S15: par.chiL19 
        27.5, 82.5;         % S16: par.KL19 
        2.5, 7.5;           % S17: par.n 
        5e8, 1.5e9;         % S18: par.Tc1 
        6.5e5, 1.95e6;      % S19: par.N0 
        0.09, 0.27;         % S20: par.lambdaNI2 
        0.08, 0.24;         % S21: par.KTbetaN 
        0.052, 0.156;       % S22: par.dN 
        0.009, 0.027;       % S23: par.KIgamma 
        1, 3;               % S24: par.KTalpha 
        0.75, 2.25;         % S25: par.lambdaM2I10 
        0.15, 0.45;         % S26: par.KI10 
        0.095, 0.285;       % S27: par.lambdaA 
        0.075, 0.225;       % S28: par.dA 
        1e7, 3e7;           % S29: par.KA 
        0.235, 0.705;       % S30: par.betac 
        2.5e-7, 7.5e-7;     % S31: par.alphaA
        1e8, 3e8;           % S32: par.Cmax 
        4e-9, 1.2e-8;       % S33: par.etaNC 
        1e-10, 3e-10;       % S34: par.etaTcC 
        5e-11, 1.5e-10      % S35: par.etaThC 
    ];
    
    % Scale LHS samples to actual parameter ranges
    for j = 1:num_params
        S(:, j) = param_ranges(j, 1) + (param_ranges(j, 2) - param_ranges(j, 1)) .* S(:, j);
    end
    
    % Initialize result storage
    R_value = zeros(n, 1);
    Param = zeros(n, num_params);
    fit = zeros(n, 6);
    
    % Create output directory if it doesn't exist
    if ~exist('output', 'dir')
        mkdir('output');
    end
    if ~exist('./result', 'dir')
        mkdir('./result');
    end
    
    % Parameter names for display and saving
    param_names = {
        'alpha1', 'KP', 'LThI12', 'KI12', 'K10Th', 'KbetaTh', ...
        'lambdaThI2', 'K2', 'dTh', 'KTbeta', 'KIgammaTr', ...
        'lambdaTcI12', 'KI10Tc', 'KTbetaTc', 'chiL19', 'KL19', 'n', ...
        'Tc1', 'N0', 'lambdaNI2', 'KTbetaN', 'dN', 'KIgamma', ...
        'KTalpha', 'lambdaM2I10', 'KI10', 'lambdaA', 'dA', 'KA', ...
        'betac', 'alphaA', 'Cmax', 'etaNC', 'etaTcC', 'etaThC'
    };
    
    % Start LHS sampling phase
    fprintf('Starting LHS sampling phase...\n');
    for i = 1:n
        % Set fixed parameters
        Parameter();
        
        % Set sampled parameters (adjusted indices)
        par.alpha1 = S(i, 1);
        par.KP = S(i, 2);
        par.LThI12 = S(i, 3);
        par.KI12 = S(i, 4);
        par.K10Th = S(i, 5);
        par.KbetaTh = S(i, 6);
        par.lambdaThI2 = S(i, 7);
        par.K2 = S(i, 8);
        par.dTh = S(i, 9);
        par.KTbeta = S(i, 10);
        par.KIgammaTr = S(i, 11);
        par.lambdaTcI12 = S(i, 12);
        par.KI10Tc = S(i, 13);
        par.KTbetaTc = S(i, 14);
        par.chiL19 = S(i, 15);
        par.KL19 = S(i, 16);
        par.n = S(i, 17);
        par.Tc1 = S(i, 18);
        par.N0 = S(i, 19);
        par.lambdaNI2 = S(i, 20);
        par.KTbetaN = S(i, 21);
        par.dN = S(i, 22);
        par.KIgamma = S(i, 23);
        par.KTalpha = S(i, 24);
        par.lambdaM2I10 = S(i, 25);
        par.KI10 = S(i, 26);
        par.lambdaA = S(i, 27);
        par.dA = S(i, 28);
        par.KA = S(i, 29);
        par.betac = S(i, 30);
        par.alphaA = S(i, 31);
        par.Cmax = S(i, 32);
        par.etaNC = S(i, 33);
        par.etaTcC = S(i, 34);
        par.etaThC = S(i, 35);
        
        % Solve the model
        try
            solve(i);
            
            % Read results
            ra = ['output/md_', num2str(i), '.dat'];
            if exist(ra, 'file')
                Q = load(ra);
                
                % Store parameters
                Param(i, :) = S(i, :);
                
                % Calculate fitted values
                for j = 1:6
                    tumor(j) = Q(100 * data_x(j) + 1, 10);
                end
                fit(i, :) = tumor;
                
                % Calculate R²
                SS_res = sum((data_y - tumor).^2);
                SS_tot = sum((data_y - mean(data_y)).^2);
                R_value(i) = 1 - (SS_res / SS_tot);
            else
                R_value(i) = -Inf; % Mark as invalid if file doesn't exist
            end
        catch ME
            fprintf('Error in iteration %d: %s\n', i, ME.message);
            R_value(i) = -Inf; % Mark as invalid if error occurs
        end
        
        % Display progress
        if mod(i, 100) == 0
            fprintf('Completed %d/%d LHS iterations\n', i, n);
        end
    end
    
    % Find the best parameter set (highest R²)
    valid_indices = R_value > -Inf;
    if any(valid_indices)
        [best_R, best_idx] = max(R_value(valid_indices));
        best_params = Param(valid_indices, :);
        best_params = best_params(best_idx, :);
        
        % Display best results
        fprintf('\nBest R² value: %.4f\n', best_R);
        fprintf('Best parameter set:\n');
        
        % Display each parameter value
        for i = 1:num_params
            fprintf('%s: %.6g\n', param_names{i}, best_params(i));
        end
        
        % Save best parameters to file
        best_params_table = array2table(best_params, 'VariableNames', param_names);
        writetable(best_params_table, './result/best_parameters.csv');
        
        % Save R² value
        R_table = table(best_R, 'VariableNames', {'R_squared'});
        writetable(R_table, './result/best_R_squared.csv');
    else
        fprintf('No valid parameter sets found. All iterations failed.\n');
        return;
    end
    
    % Save all results
    save('./result/WITHOUTDRUG.mat', 'R_value', 'Param', 'fit');
    
    % Write to Excel files
    iteration_numbers = (1:n)';
    xlswrite('./result/R2_value.xlsx', [iteration_numbers, R_value], 'Sheet1');
    xlswrite('./result/Parameters.xlsx', Param, 'Sheet1');
    
end
