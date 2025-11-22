function [y,n]=myexp1(x,p)
% Input:   x=positive real number; p=precision
% Outputs: y=Taylor approximation of e^x with precision p
%          n=number of non-zero terms used
tol=0.5*10^(1-p);
term=1;
y=0;
n=0;
error=1+tol;
while error>tol
    y=y+term;
    n=n+1;
	term=term*x/n;
    error=abs(term/y);
end
y=round(y,p,'significant');
endfunction [outputArg1,outputArg2] = untitled4(inputArg1,inputArg2)
%UNTITLED4 Summary of this function goes here
%   Detailed explanation goes here
outputArg1 = inputArg1;
outputArg2 = inputArg2;
end