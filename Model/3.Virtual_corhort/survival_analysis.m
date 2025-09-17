% Clear workspace and command window
clear
clc

% Load virtual patient parameters
dat = load("Data\Virtualpara-917.mat");
data_Cmax = dat.scaled_samples(:,8); % Extract Cmax values

% Set random seed for reproducibility
rng(121)

% Generate parameters for death probability function using Latin Hypercube Sampling
mu = 0.35 + (0.9 - 0.35) * lhsdesign(50, 1);     % Mean parameter (range: 0.35-0.9)
sigma = 0.05 + (0.09 - 0.05) * lhsdesign(50, 1); % Standard deviation parameter (range: 0.05-0.09)

%% Generate tumor burden time series for virtual patients
t = 0:0.1:35;          % Time vector (0 to 35 days in 0.1 increments)
n_sample = 50;         % Number of patients

% Load actual tumor burden data for combination therapy group
X = csvread('Data/Combination_tumor.csv');

%% Define death probability function (logistic function)
death_prob = @(chi, mu_i, sigma_i) 1./(1 + exp(-(chi - mu_i)./sigma_i));

%% Simulate patient survival status (for combination therapy group)
survival_time = zeros(n_sample, 1); % Initialize survival time vector
death_status = zeros(n_sample, 1);  % Initialize death status vector

% Process each patient
for pid = 1:n_sample
    alive = true; % Start as alive
    
    % Check each time point
    for tidx = 1:length(t)
        % Get current tumor burden (normalized by patient's Cmax)
        current_X = X(pid, tidx);
        chi = current_X / data_Cmax(pid,1); % Normalization
        
        % Calculate death probability
        p_death = death_prob(chi, mu(pid), sigma(pid));
        
        % Determine if death occurs
        if rand() < p_death && alive
            survival_time(pid) = t(tidx); % Record death time
            death_status(pid) = 1;        % Mark as deceased
            alive = false;                % Update status
            break;                        % Exit time loop
        end
    end
    
    % Handle patients who survive entire period
    if alive
        survival_time(pid) = t(end); % Record final time
        death_status(pid) = 0;       % Mark as censored (alive)
    end
end

%% Output results
fprintf('Mortality rate: %.2f%%\n', 100*mean(death_status));

%% Generate Kaplan-Meier survival curve with confidence intervals
[f, x, flo, fup] = ecdf(survival_time, 'Function','survivor', 'Censoring',1-death_status, 'Bounds','on');

% Plot KM curve with confidence intervals
figure;
stairs(x, f, 'LineWidth', 2, 'Color', 'b'); hold on;
stairs(x, flo, '--', 'Color', [0.7 0.7 0.7]); 
stairs(x, fup, '--', 'Color', [0.7 0.7 0.7]);
xlabel('Time (days)');
ylabel('Survival Probability');
title('Kaplan-Meier Curve with 95% CI');
legend('Survival Probability', '95% CI Lower', '95% CI Upper');
grid on;
hold off;

%% Process and combine immune data with survival data
data_immune = csvread('Data/immune_5-24.csv'); % Load immune data
data_immune_Com = data_immune(151:200,:);      % Extract combination group data

% Create high/low group based on median final tumor burden
median_Com = median(X(:,2001));       % Median at final time point
dat_Com = double(X(:,end) > median_Com); % 1 = high burden, 0 = low burden

% Combine immune data, group label, survival time and death status
data_cbind = [data_immune_Com, dat_Com, survival_time, death_status];

% Define column labels
data_label = {'DC','TC','Tr','Th','M1','M2','NK','PD_1','PD_L1','CCL19','Group','S_time','event'};

% Save combined dataset
writematrix(data_cbind, 'Data/data_Combin_cbind_surv_6_4.csv');
