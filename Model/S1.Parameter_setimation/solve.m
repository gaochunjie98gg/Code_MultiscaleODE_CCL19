function solve(i)
control();
global md
x0=md.x0;
xend=md.xend;
h=md.h;

y0=initialzation();

y=ODE(x0,h,xend,y0,i);
end