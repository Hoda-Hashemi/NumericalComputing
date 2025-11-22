function [y,n]=myexp2(x,p)
% Input:   x=real number; p=precision
% Outputs: y=Taylor approximation of e^x with precision p
%          n=number of non-zero terms used
tol=0.5*10^(1-p);
term=1;
y=0;
n=0;
error=1+tol;
X=abs(x);
while error>tol
    y=y+term;
    n=n+1;
	term=term*X/n;
    error=abs(term/y);
end
% @ this point, y=e^|x|
if x<0
    y=1/y;
end
y=round(y,p,'significant');
end