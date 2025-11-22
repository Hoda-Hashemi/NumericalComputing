function x=BiDiagBackSub(D,U,c)
 % x is the solution of (diag(D)+diag(U,1))*x=c
 n=length(D);
 x=zeros(n,1);
 for i=n:-1:2
     x(i)=c(i)/D(i);
     c(i-1)=c(i-1)-U(i-1)*x(i);
 end
 x(1)=c(1)/D(1);
 end   