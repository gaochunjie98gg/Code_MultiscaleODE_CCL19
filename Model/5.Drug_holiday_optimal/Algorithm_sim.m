function y=Algorithm_sim(x0, h, xend,y0,i,ccl19,anti)

Q = strcat('Result/data_','i=',num2str(i),'.dat');
fn = fopen(Q, 'w');

output(fn, x0, y0); 


x = x0;
y = y0;

while x < xend
    k1 = Model(x,y,ccl19,anti);
    k2 = Model(x + h/2, y + (h/2)*k1,ccl19,anti);
    k3 = Model(x + h/2, y + (h/2)*k2,ccl19,anti);
    k4 = Model(x + h, y + h*k3,ccl19,anti);
    
    x = x + h;
    y = y + (h/6)*(k1 + 2*k2 + 2*k3 + k4);
    
    output(fn, x, y);
end

fclose(fn);
end


function output(fn, x, y)
   fprintf(fn,'%f ',x);
   m=length(y);
for i=1:m
    fprintf(fn,'%f ',y(i));
end

 fprintf(fn,'\n');
end