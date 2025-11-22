function [y,t] = mysin1(x,p)
%Inputs:  x=real number, p=precision
%Outputs: y=Taylor approximation of sin(x) with stopping criteria
%                           ABSOLUTE ERROR <= tol:=0.5*10^(1-p)
%         t=vector of terms used in Taylor series
tol=0.5*10^(1-p);
t(1)=x; y=0;
n=1;
X=-x^2; %for computational efficiency
while abs(t(n))>tol
    y=y+t(n);
    t(n+1)=X/(4*n+2)/n*t(n);
    n=n+1;
end
y=round(y,p,'significant');
end