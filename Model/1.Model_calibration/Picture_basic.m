function Picture_basic(Index)
Index=1;
if Index == 1
    P='Control'; 
elseif Index == 2
    P='CCL19'; 
elseif Index == 3
    P='AntiPD1';  
elseif Index == 4
    P='Combination'; 
end


Q = strcat('Data/',P,'_data','.dat');
%% Load data and trans
u = load(Q);
D=u(:,2);   Th=u(:,3);   Tr=u(:,4);   Tc=u(:,5);  N=u(:,6);  M1=u(:,7); M2=u(:,8);  A=u(:,9);  C=u(:,10);  X=u(:,11);  Y=u(:,12); 
%% Load real data
data_x = [3,8,12,15,18,19];
data_y1 =[0.00332*8e7,0.09844*8e7,0.37696*8e7,0.59893*8e7,0.96786*8e7,1.14315*8e7];
data_y2 =[0.006*8e7,0.071*8e7,0.223*8e7,0.287*8e7,0.528*8e7,0.641*8e7];
data_y3 =[0.008*8e7,0.098*8e7,0.327*8e7,0.429*8e7,0.828*8e7,0.982*8e7];
data_y4 =[0.005*8e7,0.054*8e7,0.104*8e7,0.197*8e7,0.27*8e7,0.341*8e7];
DX=[data_y1;data_y2;data_y3;data_y4]';
%% Comput process
global par
I2=(par.deltaThI2*Th)/par.muI2;
I10=(par.deltaM2I10*C+par.deltaTrI10*Tr+par.deltaCI10*M2)/par.muI10;
I12=(par.deltaDI12*D+par.deltaM1I12*M1)/par.muI12;
Ta=(par.deltaThTa*Th+par.deltaTcTa*Tc+par.deltaM1Ta*M1)/par.muTa;
Ig=(par.deltaThIg*Th+par.deltaTcIg*Tc)/par.muIg;
Tb=(par.deltaM2Tb*M2+par.deltaTrTb*Tr+par.deltaCTb*C)/par.muTb;
Mc=(par.deltaMcC*C)/par.muMc;
L19=(par.deltaDC19*D+par.deltaCC19*C)/par.muC19+u(:,11);
P=par.rhoP*(Th+Tc);
L=par.rhoL*(Th+Tc+par.epic*C);
%Y=At/par.da;
P_L=par.alpha1.*P.*L./(1+par.alpha1.*L+par.alpha2*u(:,12));
F=1./(1+P_L./par.KP);

%% Legend
Cell = [D Th Tr Tc N M1 M2 A C];
Cell_name = {'D', 'Th','Tr', 'Tc', 'N', 'M1', 'M2', 'A', 'C'};
Cell_color = {'r-','b-','g-','c-','m-','y-','b-','r-','g-','b-','m-','c-'};

Cyto = [I2,I10,I12,Ta,Ig,Tb,Mc,L19];
Cyto_name = {'IL-2','IL-10','IL-12','TNF-\alpha','IFN-\gamma','T-\beta','MCSF','CCL19'};
Cyto_color = {'r-','b-','g-','c-','m-','y-','b-','r-'};
K_cyto=[par.K2, par.KI10,par.KI12,par.KTalpha,par.KIgamma,par.KTbeta,par.KMc ,par.KL19];

ICI = [P L P_L F];
ICI_name = {'P', 'L', 'P_L', 'F'};
ICI_color = {'r-', 'b-', 'g-', 'c-'};

% c1=par.etaThC*(((Th/C)^par.n1)/(par.s1^par.n1+((Th/C)^par.n1)));
% c2=par.etaTcC*(((Tc/C)^par.n2)/(par.s2^par.n2+((Tc/C)^par.n2)));

c1=Th./C;
c2=Tc./C;
XL19=par.chiL19.*(L19.^par.n./(par.KL19.^par.n+L19.^par.n));

eta=[c1,c2];
eta_color = {'c--', 'm--'};
eta_name = {'Th/C', 'Tc/C'};

Drug= [X Y];
Drug_name = {'Drug_CCL19', 'Drug_AntiPD1'};
Drug_color = {'r--', 'b--'};
%% Plot

figure('Position', [100, 100, 1000, 600]); 

% Cell curve
for i = 1:9
    subplot(3,9,i); 
    plot(u(:,1), Cell(:,i), Cell_color{i}, 'LineWidth', 2);
    hold on
    xlabel('Time (day)');
    ylabel(Cell_name{i});
end
    subplot(3,9,9); 
    plot(data_x, DX(:,Index),'ro');
    hold on
   
% Cyto curve
for i = 1:8
    subplot(3,9,9+i); 
    plot(u(:,1), Cyto(:,i), Cyto_color{i}, 'LineWidth', 2);
    hold on
    subplot(3,9,9+i); 
    plot(u(:,1), K_cyto(i)*ones(length(u(:,1)),1),Cyto_color{i}, 'LineWidth', 2);
    hold on
    xlabel('Time (day)');
    ylabel(Cyto_name{i});
end
    subplot(3,9,11); 
    plot(u(:,1), par.KI10Tc*ones(length(u(:,1)),1),'r--', 'LineWidth', 2);
    hold on
    subplot(3,9,11); 
    plot(u(:,1), par.K10Th*ones(length(u(:,1)),1),'g--', 'LineWidth', 2);
    hold on
    subplot(3,9,14); 
    plot(u(:,1), par.KIgammaTr*ones(length(u(:,1)),1),'c--', 'LineWidth', 2);
    hold on
    subplot(3,9,15); 
    plot(u(:,1), par.KbetaTh*ones(length(u(:,1)),1),'c--', 'LineWidth', 2);
    hold on
    subplot(3,9,15); 
    plot(u(:,1), par.KTbetaTc*ones(length(u(:,1)),1),'m--', 'LineWidth', 2);
    hold on
    subplot(3,9,15); 
    plot(u(:,1), par.KTbetaN*ones(length(u(:,1)),1),'g--', 'LineWidth', 2);
    hold on
    subplot(3,9,15); 
    plot(u(:,1), par.KMTb*ones(length(u(:,1)),1),'b--', 'LineWidth', 2);
    hold on




% PD-1-PD-L1
for i = 1:4
    subplot(3,9,17+i);
    plot(u(:,1), ICI(:,i), ICI_color{i}, 'LineWidth', 2);
    hold on
    xlabel('Time (day)');
    ylabel(ICI_name{i});
end
    subplot(3,9,20); 
    plot(u(:,1), par.KP*ones(length(u(:,1)),1),'b--', 'LineWidth', 2);
    hold on


for i = 1:2
    subplot(3,9,21+i);
    plot(u(:,1), Drug(:,i), Drug_color{i}, 'LineWidth', 2);
    xlabel('Time (day)');
    ylabel(Drug_name{i});
end

% for i = 1:2
%     subplot(3,9,23+i);
%     plot(u(:,1), eta(:,i), eta_color{i}, 'LineWidth', 2);
%     xlabel('Time (day)');
%     ylabel(eta_name{i});
% end

    subplot(3,9,24);
    plot(u(:,1), XL19,'g--', 'LineWidth', 2);
    hold on
    xlabel('Time (day)');
    ylabel('\xi_L19*');
    
%     subplot(3,9,27);
%     plot(u(:,1), par.Tc1*ones(length(u(:,1)),1),'r--', 'LineWidth', 2);
%     hold on
%     xlabel('Time (day)');
%     ylabel('Tc*');

