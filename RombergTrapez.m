
function [R] = RombergTrapez(f,a,b,k) % R=Romberg on Trapez up to kth order %T=zeros(k+1,1);
R=zeros(k+1,k+2);
h0=b-a;
%first 2 columns of matrix R
for i=1:k+1
    R(i,1)=h0/2^(i-1);
    R(i,2)=Trapez(f,a,b,R(i,1)); %T(i)=R(i,2);
end
%Columns 3 to k+2
for j=3:k+2
    order=j-2;
    for i=j-1:k+1
        R(i,j)=(4^order*R(i,j-1)-R(i-1,j-1) )/(4^order - 1 );
    end 
end
end

