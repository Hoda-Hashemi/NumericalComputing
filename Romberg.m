function [A,I] = Romberg(f,a,b,h,k)
    % Create the matrix A
    A=zeros(k+1,k+2);
    % Loop over all rows to:
% fill in the h values in the 1st col of A
% fill in the Comp.Trap.Rule (with h from 1st col) in 2nd col of A for i=1:k+1
    for i=1:k+1
        A(i,1)=h/2^(i-1);
        % To make Comp.Trap.Rule easier to write, introduce n & comptrap
        h=A(i,1);
        comptrap=h*( f(a) + 2*sum(f(a+h:h:b-h)) + f(b)) /2;
        A(i,2)=comptrap;
    end
% Fill in the Comp.Trap.Rules in cols 3 to k+2 of A as:
% at col j, fill rows j-1 till k+1. Ex: at col 3, start at row 2 
    for j=3:k+2
        K=j-2; % current order
        for i=j-1:k+1
            A(i,j)=(4^K*A(i,j-1)-A(i-1,j-1))/(4^K-1);
        end
    end
    % Finally, I is the bottom right entry.
    I=A(k+1,k+2);
end