function z = Model(x,y,ccl19,anti)

m=length(y);
z=zeros(m,1);
global par
Parameter();
%% Load and process

% load cell data
D=y(1);   Th=y(2);   Tr=y(3);   Tc=y(4);  N=y(5);  M1=y(6); M2=y(7);  A=y(8);  C=y(9);

% load cyto data
I2   = (par.deltaThI2*Th)/par.muI2;
I10 = (par.deltaM2I10*C+par.deltaTrI10*Tr+par.deltaCI10*M2)/par.muI10;
I12 = (par.deltaDI12*D+par.deltaM1I12*M1)/par.muI12;
Ta  = (par.deltaThTa*Th+par.deltaTcTa*Tc+par.deltaM1Ta*M1)/par.muTa;
Ig   = (par.deltaThIg*Th+par.deltaTcIg*Tc)/par.muIg;
Tb  = (par.deltaM2Tb*M2+par.deltaTrTb*Tr+par.deltaCTb*C)/par.muTb;
Mc = (par.deltaMcC*C)/par.muMc;
L19=y(10)+(par.deltaDC19*D+par.deltaCC19*C)/par.muC19;

% load ICI
P=par.rhoP*(Th+Tc);
L=par.rhoL*(Th+Tc+par.epic*C);
DY=y(11);
aaa1=par.alpha1*P*L;
aaa2=1+par.alpha1*L+par.alpha2*DY;
P_L=aaa1/aaa2;
F=par.KP/(par.KP+P_L);
% c1=par.etaThC*(((Th/C)^par.n1)/(par.s1^par.n1+((Th/C)^par.n1)));
% c2=par.etaTcC*(((Tc/C)^par.n2)/(par.s2^par.n2+((Tc/C)^par.n2)));

% load drug

index = floor(x * 100);
A_inject=ccl19(index)*100;
B_inject=anti(index)*100;

%% model

z(1)=par.lambdaDC*par.D0*(C/(par.KC+C))-par.dD*D;

z(2)=(par.LThI12*par.T40*(I12/(par.KI12+I12))*(par.K10Th/(par.K10Th+I10))*(par.KbetaTh/(par.KbetaTh+Tb))...
    +par.lambdaThI2*Th*(I2/(par.K2+I2)))*F-par.dTh*Th;

z(3)=par.lambdaTrTbeta*par.T40*(Tb/(par.KTbeta+Tb))*(par.KIgammaTr/(par.KIgammaTr+Ig))-par.dTr*Tr;

z(4)=(par.lambdaTcI12*par.T80*(I12/(par.KI12+I12))*(par.KI10Tc/(par.KI10Tc+I10))*(par.KTbetaTc/(par.KTbetaTc+Tb))...
    +par.lambdaTcI2*Tc*(I2/(par.K2+I2)))*F+par.chiL19*(L19^par.n/(par.KL19^par.n+L19^par.n))*par.Tc1-par.dTc*Tc;

z(5)=par.N0+par.lambdaNI2*N*(I2/(par.K2+I2))*(par.KTbetaN/(par.KTbetaN+Tb))-par.dN*N;

z(6)=par.M1Igamma*par.M0*(Ig/(par.KIgamma+Ig))+par.beta2M2*M2*((Ta/(par.KTalpha+Ta))+(I12/(par.KI12+I12)))...
    -par.beta1M1*M1*((Tb/(par.KMTb+Tb))+(Mc/(par.KMc+Mc)))-par.dM1*M1;

z(7)=par.lambdaM2I10*par.M0*(I10/(par.KI10+I10))-par.beta2M2*M2*((Ta/(par.KTalpha+Ta))+(I12/(par.KI12+I12)))...
    +par.beta1M1*M1*((Tb/(par.KMTb+Tb))+(Mc/(par.KMc+Mc)))-par.dM2*M2;

z(8)=par.lambdaA*A*(1-(A/par.KA))-par.dA*A;

z(9)=par.betac*(1+par.alphaA*A)*(1-(C/par.Cmax))*C-par.etaNC*N*C-par.etaThC*Th*C-par.etaTcC*Tc*C-par.dC*C;
% z(9)=par.betac*(1+par.alphaA*A)*(1-(C/par.Cmax))*C-par.etaNC*N*C-c1*C-c2*C-par.dC*C;
z(10) = A_inject-par.da*y(10);

z(11) = B_inject-par.db*y(11);

end