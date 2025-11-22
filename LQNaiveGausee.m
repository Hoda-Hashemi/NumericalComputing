function [D,U,L,V]=LQNaiveGausee(d,u,l,v)
n=length(d);
for k=1:n-2
    l(k)=l(k)/d(k); %multiplier
    v(k)=v(k)/d(k);
    d(k+1)=d(k+1)-l(k)*u(k); %modified d that is under the 
                                % nonzero elt of the prev row
    l(k+1)=l(k+1)-v(k)*u(k);%modified l
end
%last row:
l(n-1)=l(n-1)/d(n-1);
d(n)=d(n)-l(n-1)*u(n-1);

D=d
U=u
L=l
V=v