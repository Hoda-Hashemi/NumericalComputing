function [L,U]=NG_LowerPentaDiag(d,l,v,w,u)
n=length(d);
for k= 1:n-3
    l(k)=l(k)/d(k);
    v(k)=v(k)/d(k);
    w(k)=w(k)/d(k);
    d(k+1)=d(k+1)-l(k)*u(k);
    l(k+1)=l(k+1)-v(k)*u(k);
    v(k+1)=v(k+1)-w(k)*u(k);
end
w(n-4)=w(n-4)/v(n-4);
v(n-3)=v(n-3)-w(n-4)*l(n-3);
l(n-2)=l(n-2)-w(n-4)*l(n-2);
d(n-1)=d(n-1)-w(n-4)*l(n-2);

w(n-3)=w(n-3)/v(n-3);
u(n-2)=u(n-2)-w(n-3)*l(n-2);
l(n-1)=l(n-1)-w(n-3)*d(n-1);
d(n)=d(n-1)-w(n-3)*u(n-1);

L=l
U=u
end