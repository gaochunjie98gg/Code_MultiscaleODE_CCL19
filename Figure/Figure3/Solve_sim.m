function Solve_sim()

%% Load time and parameter
x0=0;
xend=19;
h=0.01;
global par
Parameter_sim();


%% Computational framework

% Treatment plan
Index = 4;

if Index == 1
    par.gammaA = 0;  par.gammaB = 0; 
elseif Index == 2
    par.gammaA = 20.69;  par.gammaB = 0; 
elseif Index == 3
    par.gammaA = 0;  par.gammaB = 606.7;    
elseif Index == 4
        par.gammaA = 20.69;   par.gammaB = 606.7;  
end

% Virtual experiment
load ./Data/paraPRCC-5-7-2;
Sample = 1000;
tumor=zeros(1901,Sample);
for i = 1:Sample
par.alpha1                          = scaled_samples(i,1); 
par.alpha2                           = scaled_samples(i,2);
par.KP                                 = scaled_samples(i,3);                  
par.chiL19                           =scaled_samples(i,4);     
par.KL19                             =scaled_samples(i,5);   
par.Tc1                               =scaled_samples(i,6);   
par.betac                            =scaled_samples(i,7);      
par.Cmax                            =scaled_samples(i,8);              
par.etaNC                           =scaled_samples(i,9);                  
par.etaTcC                          =scaled_samples(i,10);   
par.etaThC                          =scaled_samples(i,11);            
par.dC                                  =scaled_samples(i,12);               
par.D0                                 =  scaled_samples(i,13);                  
par.T40                                = scaled_samples(i,14);                    
par.T80                                =scaled_samples(i,15);            
par.M0                                =scaled_samples(i,16);             

y0=Initialzation();
y=Algorithm_sim(x0,h,xend,y0,Index,i);

Q=strcat('Sample/','Combination','_data_',num2str(i),'.dat');
Data=load(Q);
tumor(:,i)= Data(:,10);
disp(i);
end
save ./Data/tumor-5-7-2

end