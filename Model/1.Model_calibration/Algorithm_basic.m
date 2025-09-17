function  y=Algorithm_basic(x0,h,xend,y0,Index)

%% Save data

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
fn=fopen(Q,'w');
output(fn,x0,y0);

%% Runge Kutta algorithm

x = x0;
y = y0;

while x < xend
    
    k1 = Model(x , y);
    k2 = Model(x + h/2, y + (h/2)*k1);
    k3 = Model(x + h/2, y + (h/2)*k2); 
    k4 = Model(x + h, y + h * k3);

    x = x + h;
    y = y + (h/6) * (k1 + 2 * k2 + 2 * k3 + k4);
    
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