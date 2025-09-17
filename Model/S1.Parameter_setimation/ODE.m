
function  y=ODE(x0,h,xend,y0,i)


%% save data
fn=fopen(['output/md_',num2str(i),'.dat'],'w');
output(fn,x0,y0);
% 定义一个包含多个字符串的数组


x = x0;
y = y0;
while x < xend
    
    k1 = funs(x , y);
    k2 = funs(x + h/2, y + (h/2)*k1);
    k3 = funs(x + h/2, y + (h/2)*k2); 
    k4 = funs(x + h, y + h * k3);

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