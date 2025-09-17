function Solve_sim_N0M0()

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

N0=linspace(0,1.3e+6*2,20);
M0=linspace(0,8e+7*2,20);


Th_Cell=zeros(length(N0),length(M0));
Tr_Cell=zeros(length(N0),length(M0));
Tc_Cell=zeros(length(N0),length(M0));
NK_Cell=zeros(length(N0),length(M0));
M1_Cell=zeros(length(N0),length(M0));
M2_Cell=zeros(length(N0),length(M0));
C_L19=zeros(length(N0),length(M0));
PD_L1=zeros(length(N0),length(M0));
Tumor=zeros(length(N0),length(M0));
for i = 1:length(N0)
    for j=1:length(M0)
        par.N0 = N0(i);
        par.M0 = M0(j);
        y0=Initialzation();
        y=Algorithm_sim_N0M0(x0,h,xend,y0,i,j);
        Q = strcat('Drug/data_','N0=',num2str(i),'M0=',num2str(j),'.dat');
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
str = strcat('Result/data_N0M0_',num2str(Index),'.mat');
save(str)


end