function MyBisection(f,a,b,tol,nMax)
n=0;

l0=b-a;

while AbsErr > tol && n<nMax
    n=n+1;
    AbsErr=1+tol;
    r(n)=(b+a)/2;
    frfa = f(r(n))*f(a);
    if frfa<0
        b= r(n);
    elseif frfa >0
        a=r(n);
    elseif frfa == 0
        disp("exact root found")
        return
    end
    AbsErr = (b-a)/l0;

end
if AbsErr>tol
    disp("no convergence")

end
end