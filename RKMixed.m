function [t,y] = RKMixed(f,t0,T,y0,n,n0)

h=(T-t0)/n;

y=zeros(n+1,1);


y(1)=y0;

t=t0:h:T;

for i=1:n0
    k1=f(t(i),y(i));
    k2=f(t(i)+(h/2),y(i)+(h/2)*k1);
    k3=f(t(i)+h,y(i)+h*k2);
    y(i+1)=y(i) + (h/4)*(k1+2*k2+k3);
end

for i=n0:n-n0
    k1=f(t(i),y(i));
    y(i+1)=y(i) + h*k1 ;
end

