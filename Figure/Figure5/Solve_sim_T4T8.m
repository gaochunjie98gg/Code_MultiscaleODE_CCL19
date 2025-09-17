function Solve_sim_T4T8()

%% Load time and parameter
x0=0;
xend=20;
h=0.01;
global par
Parameter();

Index=3;
if Index == 1
    par.gammaA = 0;  par.gammaB = 0; 
elseif Index == 2
    par.gammaA = 20.69;  par.gammaB = 0; 
elseif Index == 3
    par.gammaA = 0;  par.gammaB = 606.7;    
elseif Index == 4
        par.gammaA = 20.69;   par.gammaB = 606.7;  
end

%% Computational framework

% Treatment plan

T4=linspace(0,1.88e+9*2,20);
T8=linspace(0,9.39e+8*2,20);
% Virtual experiment
% Tumor_0=9.2205e+07;


Th_Cell=zeros(length(T4),length(T8));
Tr_Cell=zeros(length(T4),length(T8));
Tc_Cell=zeros(length(T4),length(T8));
NK_Cell=zeros(length(T4),length(T8));
M1_Cell=zeros(length(T4),length(T8));
M2_Cell=zeros(length(T4),length(T8));
C_L19=zeros(length(T4),length(T8));
PD_L1=zeros(length(T4),length(T8));
Tumor=zeros(length(T4),length(T8));


for i = 1:length(T4)
    for j=1:length(T8)
        par.T40 = T4(i);
        par.T80 = T8(j);
        y0=Initialzation();
        y=Algorithm_sim_T4T8(x0,h,xend,y0,i,j);
        Q = strcat('Drug/data_','T4=',num2str(i),'T8=',num2str(j),'.dat');
        Da=load(Q);
        C_L19(i,j)=Da(2001,11)+(par.deltaDC19*Da(2001,2)+par.deltaCC19*Da(2001,10))/par.muC19;
        PD_L1(i,j)=par.rhoL*(Da(2001,3)+Da(2001,5)+par.epic*Da(2001,10));
        Th_Cell(i,j)=Da(2001,3);
        Tr_Cell(i,j)=Da(2001,4);
        Tc_Cell(i,j)=Da(2001,5);
        NK_Cell(i,j)=Da(2001,6);
        M1_Cell(i,j)=Da(2001,7);
        M2_Cell(i,j)=Da(2001,8);
        Tumor(i,j)=Da(2001,10);
    end
end
% Stabdard Drug
str = strcat('Result/data_T4T8_',num2str(Index),'.mat');
save(str)


end