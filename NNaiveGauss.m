function [MN,D,C,K] = NNaiveGauss(d,c,k)
%Input:3 Vectors d,c,k: length:n,n-1,n-1
%d=main Diag;c=1st col;k=last col of matrix N:DiagDominant
%Apply Naive Gauss
%Output:MN=modified matrix and D,C,K:modied vectors
n=length(d);
% 1 Reduction only
for i=1:n-1
    c(i)=c(i)/d(1); % multipliers
end
for i=1:n-2
    k(i+1)=k(i+1)-c(i)*k(1);
end
d(n)=d(n)-c(n-1)*k(1);
D=d;C=c;K=k;
%MN=zeros(n);
MN=diag(D);
MN(2:n,1)=C;
MN(1:n-1,n)=K;
end
