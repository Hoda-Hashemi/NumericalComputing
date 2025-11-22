function [y,t] = mysin2(x,p)
%Inputs:  x=real number, p=precision
%Outputs: y=Taylor approximation of sin(x) with stopping criteria
%                           RELATIVE ERROR <= tol:=0.5*10^(1-p)
%         t=vector of terms used in Taylor series
tol=0.5*10^(1-p); error=1+tol;
t(1)=x; y=0;
n=1;
X=-x^2; %for computational efficiency
while error>tol
    y=y+t(n);
    t(n+1)=X/(4*n+2)/n*t(n);
    error=abs(t(n+1)/y);
    n=n+1;
end
y=round(y,p,'significant');
end