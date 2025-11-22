tridiagonal t= conv2(eye(4),[-1 2 -1],'same')


difference between the scaled and unscaled algo

S=max(abs(A’))’;
    [Max PvtRow]=max(abs(A(IV(k:n),k))./S(IV(k:n)));

rational:
>> format rat
>> [U,L,c] = ColNaiveGauss(A,b)
