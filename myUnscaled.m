function [L,U,P,s]=myUnscaled(A)
n=size(A,1);
IV=1:n;
s=0;
for k=1:n-1 % At reduction k (think column k)
     % find position PvtRow of abs max of kth col starting at row k as to IV
    [MaxPvtRow]=max(abs(A(IV(k:n),k)));
    PvtRow= PvtRow + (k-1); % add k-1 = number of previous pivots
    if PvtRow ~= k % i.e. Need to do a row exchange
        IV([k PvtRow])= IV([PvtRow k]);
        s=s+1;

    end
    % Same as Naive Gauss, except access row indices via IV
    piv=A(IV(k),k);
    for i=k+1:n
    A(IV(i),k)=A(IV(i),k)/piv;
        for j=k+1:n
            A(IV(i),j)=A(IV(i),j)-A(IV(i),k)*A(IV(k),j);
        end    
    end
end
I=eye(n);
U=triu(A(IV,:));
L=tril(A(IV,:),-1)+I;
P=I(IV,:);
end