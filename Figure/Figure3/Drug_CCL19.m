function A=Drug_CCL19(t)
global par
k=[3:3:19];
n=length(k);

for i=1:n
    if k(i)<=t&&(k(i)+1/100)>t
        A=100*par.gammaA;
        break;
    else
        A=0;
    end
end

end