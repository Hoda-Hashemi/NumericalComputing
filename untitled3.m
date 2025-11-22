
function [T] = Trapez3(f,a,b,n)
%Output: Approximation to Integral I(a,b) h=(b-a)/n ;
S=(f(a)+f(b))/2 ;
X=a+h:h:a+(n-1)*h ;
Y=f(x);
S=S+sum(y);
T=S*h
end