function [MS,D,R,V] = SNaiveGauss(d,r,v)
%Input 3 vectors:Main Diag d=[d(1),...,d(n)]
%          1st row  r=[r(1),...,r(n-1)]
%          last row v=[v(1),...,v(n-1)]
%Output: Modified Vectors D,R,K and Modified Matrix MS
n=length(d);
%Compute multiplier for 1st reduction
v(1)=v(1)/d(1);
% Modified Elements for 1st Reduction only
for i=2:n-1
    v(i)=v(i)-v(1)*r(i-1);
end
% Modify d(n)
d(n)=d(n)-v(1)*r(n-1);

% Compute multipliers of reductions k=2 to n-1
for i=2:n-1
    v(i)=v(i)/d(i);
end
% Exract modified vectors
D=d;R=r;V=v;
MS=diag(D);
MS(1,2:n)=R;
MS(n,1:n-1)=V;
end


