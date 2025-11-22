function [T]=Trapez(f,a,b,h)
n=(b-a)/h;
SUM=(f(a)+f(b))/2;
for i=1:n-1
    SUM=SUM+f(a+i*h);
end
T=SUM*h ;
end
