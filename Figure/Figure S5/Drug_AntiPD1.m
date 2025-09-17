function B = Drug_AntiPD1(t)
global par
k=[5:4:19];
n=length(k);

for i=1:n
    if k(i)<=t&&(k(i)+1/100)>t
        B=100*par.gammaB;
        break;
    else
        B=0;
    end
end

end