
num_samples = 1000;
rng(11);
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
dC                                  =0.142; 
D0                                 =  1.94e+7;                        
T40                                = 1.88e+9;                       
T80                                =9.39e+8;                     
M0                                =8e+7;                      

mean_param=[  alpha1; alpha2; KP ;  chiL19 ; KL19;   Tc1    ; betac   ;   Cmax   ;  etaNC ; ...
   etaTcC; etaThC ; dC;D0;T40;T80;M0];
lower_bound = mean_param*0.8;
upper_bound = mean_param*1.2;

% LHS sampling
scaled_samples=zeros(num_samples,length(mean_param));
for i=1:length(mean_param)
scaled_samples(:,i) = lower_bound(i) + (upper_bound(i) - lower_bound(i)) *lhsdesign(num_samples, 1);
end

save ./Data/paraPRCC-5-7-2
