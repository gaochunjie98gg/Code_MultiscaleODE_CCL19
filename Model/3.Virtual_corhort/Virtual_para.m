clear
clc
num_samples = 50;

alpha1                          = 0.00004; 
alpha2                           = 0.02;                       
KP                                 = 50;                  
chiL19                           =1;        
KL19                             =55;            
Tc1                               =1E+9;                 
betac                            =0.47;         
Cmax                            =2E+08;               
etaNC                           =8e-9 ;                  
etaTcC                          =2e-10;              
etaThC                          =1e-10;                
dC                               =0.142; 
D0                               =  1.94e+7;                        
T40                              = 1.88e+9;                       
T80                              =9.39e+8;                     
M0                               =8e+7;                      

mean_Naive=[ D0;T40;T80;M0];
mean_CCL19=[ chiL19 ; KL19;   Tc1];
mean_AntiPD1=[alpha1; alpha2; KP];
mean_tumor=[betac ; Cmax ; etaNC ; etaTcC; etaThC ; dC;];

lower_bound = [mean_AntiPD1*0.8;mean_CCL19*0.7;mean_tumor*0.9;mean_Naive*0.5];
upper_bound = [mean_AntiPD1*1.2;mean_CCL19*1.3;mean_tumor*1.1;mean_Naive*1.5];


% LHS sampling
scaled_samples=zeros(num_samples,length(lower_bound));
for i=1:length(lower_bound)
scaled_samples(:,i) = lower_bound(i) + (upper_bound(i) - lower_bound(i)) *lhsdesign(num_samples, 1);
end

save Data/Virtualpara-917
