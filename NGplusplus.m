function[L,U]= NGplusplus(A)
n=size(A,1);
IV=1:n;
for k=1:n-1
    piv=A(IV(k),k);
    for i=k+1:n
        A(IV(i),k)= A(IV(i),k)/piv;
        for j=k+1:n
            A(IV(i),j)=A(IV(i),j)-A(IV(i),k)*A(IV(k),j);
        end
    end
end

I=eye(n);
U=triu(A(IV,:));
L=tril(A(IV,:),-1)+I;
end