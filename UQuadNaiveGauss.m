function [D,U,W,L] = UQuadNaiveGauss(d,u,w,l)
n=length(d);
for k=1:n-2 % for all reductions except last
     l(k)=l(k)/d(k);
     d(k+1)=d(k+1)-l(k)*u(k);
     u(k+1)=u(k+1)-l(k)*w(k);
end
% for the last reduction
l(n-1)=l(n-1)/d(n-1);
d(n)=d(n)-l(n-1)*u(n-1);
% Define output
D=d;U=u;W=w;L=l;
end