function Solve_basic()

%% Load time and parameter
x0=0;
xend=20;
h=0.01;
Parameter();
global par

%% Computational framework

Index =1;

if Index == 1
    par.gammaA = 0;  par.gammaB = 0; 
elseif Index == 2
    par.gammaA = 20.69;  par.gammaB = 0; 
elseif Index == 3
    par.gammaA = 0;  par.gammaB = 606.7;    
elseif Index == 4
    par.gammaA = 20.69;  par.gammaB = 606.7;  
end

y0=Initialzation();
y=Algorithm_basic(x0,h,xend,y0,Index);
Picture_basic(Index);
end