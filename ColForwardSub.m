function x = ColForwardSub(L,c)
%input: L=n*n lower triangular matrix with multipliers, c= col vector of
%len n
%output: x=col vector of len n such that Lx=c
n=length(c);
x=zeros(n,1);
for j=1:n
    x(j)=c(j)/L(j,j);
    for i = j+1:n
        c(i)=c(i)-L(i,j)*x(j);
    end
end
end