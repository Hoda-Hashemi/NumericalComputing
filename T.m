function [y,t,n]=T(x,p,)

tol=0.5*10^(1-p);
AbsErr=1+tol;
t(1)=x;
y=0;
n=1;
while AbsErr> tol
    n=n+1;
    y=y+t(1);
    t(n+1)=-[(-3*x^2)/n*(n+1)]*t(n);
    AbsErr=Abs(t(1)/y);
end
y=round(y,p,"significant");
end

