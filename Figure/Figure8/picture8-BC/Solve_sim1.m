function Solve_sim1()

x0 = 0.01;
xend = 35;
h = 0.01;
t = x0:h:xend; 
Parameter();

% Set up 6 Scenarios
ccl19_doses = zeros(6,35);
anti_doses = zeros(6,35);


% Scenario 1: Baseline regimen
ccl19_doses(1,[5,8,11,14,17]) = 20.69;     
anti_doses(1,[5,9,13,17]) = 606.7;    %
% Scenario 2: CCL19 first
ccl19_doses(2,[5,8,11,14,17]) = 20.69;      % 
anti_doses(2,[9,13,17,21]) = 606.7;    % 
% Scenario 3: Anti-PD-1 first
ccl19_doses(3,[8,11,14,17,20]) = 20.69;    % 
anti_doses(3,[5,9,13,17]) = 606.7;    % 

% Scenario 4: SDD
ccl19_doses(4,5) = 41.38;    % 
ccl19_doses(4,8) = 20.69;    % 
ccl19_doses(4,11) = 10.35;    % 
ccl19_doses(4,14) = 5.17;    % 
ccl19_doses(4,17) = 5.17;    % 

anti_doses(4,5) = 1213.4;  % 
anti_doses(4,9) = 606.7;  % 
anti_doses(4,13) = 303.35;  % 
anti_doses(4,17) = 303.35;  % 

% Scenario 5: LFHD
ccl19_doses(5,[5,12]) = 51.675;   
anti_doses(5,[5,12]) = 1213.4;

% Scenario 6: HFLD
ccl19_doses(6,[5,6,7,8,9,10,11,12,13,14,15,16,17,18]) = 7.38;      % 
anti_doses(6,[5,6,7,8,9,10,11,12,13,14,15,16,17,18]) = 173.34;  %


ccl19_vector = zeros(6, length(t));
anti_vector = zeros(6, length(t));

steps_per_day = 1 / h; 

for i = 1:6
    for j = 1:35
        if ccl19_doses(i, j) > 0
            time_index = floor(j * steps_per_day) + 1;
            ccl19_vector(i, time_index) = ccl19_doses(i, j);
        end

        if anti_doses(i, j) > 0
            time_index = floor(j * steps_per_day) + 1;
            anti_vector(i, time_index) = anti_doses(i, j);
        end
    end
end

for i=1:6
    y0=Initialzation();
    y=Algorithm_sim(x0, h, xend, y0,i,ccl19_vector(i,:),anti_vector(i,:));
end

save Result/data_5-25.mat
end

