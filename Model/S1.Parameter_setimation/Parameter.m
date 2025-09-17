function Parameter()

global par

%% Systems parameter
% DC
par.D0 = 1.94e+7;         % Chen 2022
par.lambdaDC = 20;        % Chen 2022
par.dD = 0.3;             % Li 2022
par.KC = 1e7;             % Li BMB 2024

% PD-1-PD-L1
% par.alpha1 = 0.00004;     % assumed
% par.KP = 50;              % assumed
par.rhoP = 1e-6;          % Li.2024.BMB
par.rhoL = 2.5e-6;        % Li.2024.BMB
par.epic = 50;            % Storey2020

% Th
par.T40 = 1.88e+9;        % Chen 2022
% par.LThI12 = 2;           % assumed
% par.KI12 = 0.3;           % assumed
% par.K10Th = 0.3;          % assumed
% par.KbetaTh = 2.5;        % assumed
% par.lambdaThI2 = 0.2;     % assumed
% par.K2 = 4;               % assumed
% par.dTh = 0.2;            % assumed

% Tregs
par.lambdaTrTbeta = 1.5;  % Li BMB 2024
% par.KTbeta = 0.0681;      % assumed
% par.KIgammaTr = 0.05;     % assumed
par.dTr = 0.1;            % Li BMB 2024

% CTLs
par.T80 = 9.39e+8;        % chen2022
% par.lambdaTcI12 = 1.25;   % assumed
% par.KI10Tc = 1;           % assumed
% par.KTbetaTc = 1;         % assumed
par.lambdaTcI2 = 0.3;     % Li BMB 2014
% par.chiL19 = 1;           % assumed
% par.KL19 = 55;            % assumed
% par.n = 5;                % assumed
par.dTc = 0.2;            % Li BMB 2014
% par.Tc1 = 1E+9;           % assumed

% NK
% par.N0 = 1.3e+6;          % assumed
% par.lambdaNI2 = 0.18;     % assumed
% par.KTbetaN = 0.16;       % assumed
% par.dN = 0.104;           % assumed

% M1
par.M0 = 8e+7;            % Li BMB
par.M1Igamma = 0.8;       % assumed
par.beta2M2 = 0.00234;    % Lai2018
par.beta1M1 = 0.15;       % Lai2018
% par.KIgamma = 0.018;      % assumed
% par.KTalpha = 2;          % assumed
par.KMc = 1;              % Li2022
par.dM1 = 0.3;            % Li2022


% M2
% par.lambdaM2I10 = 1.5;    % assumed
% par.KI10 = 0.3;           % assumed
par.dM2 = 0.3;            % Li2022

% Adipocytes
% par.lambdaA = 0.19;       % assumed
% par.dA = 0.15;            % assumed
% par.KA = 2e7;             % assumed

% Tumor
% par.betac = 0.47;         % assumed
% par.alphaA = 5E-07;       % assumed
% par.Cmax = 2E+08;         % assumed
% par.etaNC = 8e-9;         % assumed
% par.etaTcC = 2e-10;       % assumed
% par.etaThC = 1e-10;       % assumed
par.dC = 0.142;           % Li BMB 2014

% IL-2
% par.deltaThI2 = 5e-9;     % assumed
par.muI2 = 2.38;          % Friedman2018

% IL-12
% par.deltaDI12 = 2.5e-9;   % assumed
% par.deltaM1I12 = 1e-9;    % assumed
par.muI12 = 3.3;          % Liu2002

% IL-10
% par.deltaM2I10 = 1e-9;    % assumed
% par.deltaTrI10 = 1.4e-9;  % assumed
par.deltaCI10 = 1.3e-10;  % Robertson2012
par.muI10 = 5.94;         % Mueller2015

% TNF-alpha
par.deltaThTa = 8.5e-9;   % lai
par.deltaTcTa = 5.5e-8;   % lai
par.deltaM1Ta = 8.5e-8;   % lai
par.muTa = 55;            % Oliver(1993)

% IFN-gamma
% par.deltaThIg = 1e-10;    % assumed
% par.deltaTcIg = 1e-9;     % assumed
par.muIg = 34.7;          % Foon(1985)

% TGF-beta
par.deltaM2Tb = 5.5e-7;   % Robertson2012
par.deltaTrTb = 1.8e-8;   % Robertson2012
par.deltaCTb = 1.1e-7;    % Robertson2012
par.muTb = 198;           % Johnson(2016)

% Mc
par.deltaMcC = 1.2e-7;    % lai
par.muMc = 4.8;           % Lai2018

% CCL19
% par.deltaDC19 = 2E-07;    % assumed
% par.deltaCC19 = 1e-6;     % assumed
% par.muC19 = 7.89;         % assumed

%% Anti-PD-1 parameter
par.alpha2 = 0.02;        % assumed
par.db = 0.9;             % assumed

%% CCL19 parameter
par.da = 0.3;             % assumed

end
