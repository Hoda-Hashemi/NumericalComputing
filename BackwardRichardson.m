%Input:	 f=(smooth)function; h0=largest h;
%		 k=order of Richardson Operator, a=real Number
%Output: A=matrix of approximations of f'(a),
%		 D=Backward kth order Rich. Approx. of f'(a)
function [A,D] = BackwardRichardson(f,a,h0,k)
A=zeros(k+1,k+2);
% Cols 1 & 2 store values of h and back diffs
for i=1:k+1
    A(i,1)=h0/2^(i-1);
    A(i,2)=(f(a)-f(a-A(i,1)))/A(i,1);  %recall h=A(i,1)
end
% Cols 3 to k+2 store Richardson extrapolations
for j=3:k+2
    K=j-2; % current order
    for i=j-1:k+1
        A(i,j)=(2^K*A(i,j-1)-A(i-1,j-1))/(2^K-1);
    end
end
D=A(k+1,k+2);
end
