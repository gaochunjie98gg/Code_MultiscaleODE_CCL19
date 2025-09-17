function Solve_sim()

%% Load time and parameter
x0=0;
xend=20;
h=0.01;
global par
Parameter();


%% Computational framework

% Treatment plan

Drug_A=linspace(0,20.69*2,21);%最大剂量5μg
Drug_B=linspace(0,606.7*2,21);%最大剂量20mg/kg

% Virtual experiment
% Tumor_0=9.2205e+07;
% Tumor_stand=3.7695e+07;

tumor=zeros(length(Drug_A),length(Drug_B));
QA=zeros(length(Drug_A),length(Drug_B));
PA=zeros(length(Drug_A),length(Drug_B));
for i = 1:length(Drug_A)
    for j=1:length(Drug_B)
        par.gammaA = Drug_A(i);
        par.gammaB = Drug_B(j);
        y0=Initialzation();
        y=Algorithm_sim(x0,h,xend,y0,i,j);
        Q = strcat('Drug/data_','A=',num2str(i),'B=',num2str(j),'.dat');
        Da=load(Q);
        S =strcat('Drug/data_','A=1','B=1','.dat');
        DS=load(S);
        Tumor_0=DS(2001,10);
        W =strcat('Drug/data_','A=11','B=11','.dat');
        DW=load(W);
        Tumor_stand=DW(2001,10);
        tumor(i,j)=Da(2001,10);
        PA(i,j)=(tumor(i,j)-Tumor_0)/Tumor_0;
        QA(i,j)=(tumor(i,j)-Tumor_stand)/Tumor_stand;          
    end
end
% Stabdard Drug
save Result/data_6-5-1


end