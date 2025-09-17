function Parameter_sim()

global par

%% Systems parameter
% DC
% par.D0                         =  1.94e+7;                          % Chen 2022       (1.94e+7)
par.lambdaDC             =  20;                                   % Chen 2022     £¨20£©
par.dD                          =  0.3;                                 % Li 2022           £¨0.3£©
par.KC                          = 1e7;                                 % Li BMB 2024   £¨1e7£©
%PD-1-PD-L1
% par.alpha1         = 0.00004;                             % Li BMB 2024   ?¡§1E-8??
% par.KP               = 50;                             % Storey2020     ?¡§2e-4??
par.rhoP            = 1e-6;                                          %Li.2024.BMB      ?¡§1e-6??
par.rhoL            = 2.5e-6;                                      %Li.2024.BMB     ?¡§2.5e-6??
par.epic             = 50;                                            %Storey2020       ?¡§50??
%%Th
% par.T40                          = 1.88e+9;                       %Chen 2022           ?¡§1.88e+9??
par.LThI12                     =2;                                    %Lai2018             ?¡§27.96??
par.KI12                         =0.3;                               %Lai  2017           ?¡§0.8??
par.K10Th                      =0.3;                                    %Lai  2017           ?¡§0.01857??
par.KbetaTh                   =2.5;                                %Lai   2017            ?¡§0.016??
par.lambdaThI2             =0.2;                                   %Li BMB 2024       ?¡§1??
par.K2                            =4;                                %Lai  2017             ?¡§0.0237??
par.dTh                          =0.2;                                 %Li BMB 2024         ?¡§0.2??
%%Tregs
par.lambdaTrTbeta        =1.5;                              %Li BMB 2024           ?¡§1.5??
par.KTbeta                     =4;                          %Lai 2017                  ?¡§0.206??
par.KIgammaTr              =0.05;                         %Li2022                    ?¡§0.018??
par.dTr                           =0.1;                               %Li BMB 2024            ?¡§0.1??
%%CTLs
% par.T80                           =9.39e+8;                      %chen2022                ?¡§9.39e+8??
par.lambdaTcI12             =1.25;                            %Lai2018                  ?¡§24.9??
par.KI10Tc                       =1;                      %assumed             
par.KTbetaTc                   =1;                                %assumed
par.lambdaTcI2                =0.3;                               %Li BMB 2014              (75)
% par.chiL19                        =1;              %assumed
% par.KL19                           =55;             %assumed
par.n                                 =5;                              %assumed
par.dTc                             =0.2;                            %Li BMB 2014              (2)
% par.Tc1                             =1E+9;                   %assumed###
%%NK
par.N0                               =1.3e+6;                     %Kuznetsov 1994
par.lambdaNI2                  =0.18;                         %%assumed
par.KTbetaN                      =0.16;                        %Storey2020***
par.dN                               =0.104;                       %%assumed
%%%M1
% par.M0                               =8e+7;                        %est
par.M1Igamma                  =0.8;                            %est
par.beta2M2                      =0.00234;                   %Lai2018
par.beta1M1                      =0.15;                         %Lai2018     
par.KIgamma                     =0.05;                     %Li2022***
par.KTalpha                        =2;                          %Lai2018
par.KMc                              =1;                             %Li2022
par.dM1                              =0.3;                          %Li2022
par.KMI12                            =0.15;                       %Lai and 2017****
par.KMTb                            =0.06806;                  %Lai and 2017****
%%M2
par.lambdaM2I10                =1.5;                         %est
par.KI10                               =0.3;                  %%Lai and 2017****
par.dM2                               =0.3;                          %Li2022
%%Adipocytes
par.lambdaA                        =0.19;                       %assumed####
par.dA                                  =0.15;                       %assumed####
par.KA                                  =2e7;                        %assumed####
%%%Tumor
% par.betac                              =0.47;         %assumed####0.55636900
par.alphaA                           =5E-07;          % assumed####7.2273E-07
% par.Cmax                             =2E+08;               %assumed####156368390.3
% par.etaNC                            =8e-9 ;                      %assumed####
% par.etaTcC                            =2e-10;                         %assumed####0.2
% par.etaThC                            =1e-10;                       %assumed####0.1
% par.dC                                    =0.142;                   %Li BMB 2014              (0.142)
%%%IL-2
par.deltaThI2                          =5e-9;                    %est
par.muI2                                 =2.38;                     % Friedman2018
%%Il-12
par.deltaDI12                           =2.5e-9;                %est
par.deltaM1I12                        =1e-9;                   %est
par.muI12                                 =3.3;                     %Liu2002
%%IL-10
par.deltaM2I10                        =1e-9;                   %est
par.deltaTrI10                          =1.4e-9;                %Robertson2012
par.deltaCI10                           =1.3e-10;               %Robertson2012
par.muI10                                =5.94;                    %Mueller2015
%%TNF-alpha
par.deltaThTa                           =8.5e-9;                %est
par.deltaTcTa                           =5.5e-8;                %est
par.deltaM1Ta                         =8.5e-8;                 %est
par.muTa                                 =55;                       %Oliver(1993)
%%%IFN-gamma
par.deltaThIg                           =1e-10;                  %est
par.deltaTcIg                            =1e-9;                   %est
par.muIg                                   =34.7;                   %Foon(1985)
%%TGF-beta
par.deltaM2Tb                          =5.5e-7;                 %Robertson2012
par.deltaTrTb                            =1.8e-8;                 %Robertson2012
par.deltaCTb                             =1.1e-7;                 %Robertson2012
par.muTb                                  =198;                     %Johnson(2016)
%%Mc
par.deltaMcC                             =1.2e-7;               %est
par.muMc                                   =4.8;                  %Lai2018
%%CCL19
par.deltaDC19                            =2E-07;               %assumed###
par.deltaCC19                            =1e-6;                 %assumed###
par.muC19                                 =7.89;                 %assumed###
 
 
%% Anti-PD-1 parameter
% par.alpha2                           = 0.02;                       % Li BMB 2024    
par.db                                  = 0.9;
 
%% CCL19 parameter
par.da                                  =0.3;

end

