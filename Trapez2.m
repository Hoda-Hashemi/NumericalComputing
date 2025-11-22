function[T]=Trapez2(f,a,b,h) %m=number of intervals n=(b-a)/h; SUM=(f(a)+f(b))/2;
for i=1:n-1
    y(i)=f(a+i*h);
end
SUM=SUM+sum(y);
T=SUM*h;
end