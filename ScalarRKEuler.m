function [y] = ScalarRKEuler(f,t0,T,y0,n)
h=(T-t0)/n;
y=zeros(n+1,1);
y(1)=y0;
t=t0:h:T;
for i=1:n
    k1=f(t(i),y(i));
    y(i+1)=y(i) + h*k1 ;
end
