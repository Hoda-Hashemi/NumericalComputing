
% Input: f: function; h: GREATEST value with 0 < h <=1; k: highest order of Richardson
% operator;  a : the value at which f’(a) is sought.
%  A: Rectangular  "lower-triangular" matrix  of size (k+1 x k+2):
%           column 1 = all  values of h from greatest to smallest
%           column 2 = Forward-Difference Approximations
%           column 3 to column (k+2)= Richardson  approximations:1st  to  kth order
% Output : D=A(k+1, k+2) :  best approximation to derivative f’(a)
function D = ForwardRichardson(f,k,h,a)
A = zeros(k+1,k+2) ;
for i=1:k+1
     A(i,1)=h/ 2^(i-1) ;
     A(i,2)=(f(a + A(i,1))-f(a)) / A(i,1)  ;
end
for j=3: k+2
   order=j-2 ;
   for i=j-1: k+1
        A(i,j)=(2^order * A(i, j-1) - A(i-1, j-1))/ (2^order  - 1);
   end
end
D = A(k+1,k+2) ;