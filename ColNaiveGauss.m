function [U,L,c]=ColNaiveGauss(A,b)
n=size(A,1);
for k=1:n-1 %all the pivots are on the main diagonal
    piv= A(k,k);
    for i=k+1:n %to calculate the multipliers 
        A(i,k)=A(i,k)/piv;
        b(i)= b(i)-A(i,k)*b(k);
        for j= k+1:n 
            A(i,j)=A(i,j)-A(i,k)*A(k,j);
            
        end
    end
end
U=triu(A)
L=eye(n)+tril(A,-1)
b=b'
end