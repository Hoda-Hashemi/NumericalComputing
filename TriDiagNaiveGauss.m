function [D,L,U]=TriDiagNaiveGauss(d,l,u)
n=length (d);
for k=1:n-1
    l(k)=l(k)/d(k); %multiplier
    d(k+1)=d(k+1)-l(k)*u(k); %modified elt

end
D=d
L=l
U=u