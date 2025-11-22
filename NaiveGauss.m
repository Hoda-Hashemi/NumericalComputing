function [L,U]=NaiveGauss(A)
n=size(A,1);
for k=1:n-1 %all the pivots are on the main diagonal
    piv= A(k,k);
    for i=k+1:n %to calculate the multipliers 
        A(i,k)=A(i,k)/piv;
        for j= k+1:n 
            A(i,j)=A(i,j)-A(i,k)*A(k,j);
        end
    end
end
U=triu(A)
L=eye(n)+tril(A,-1)

end
