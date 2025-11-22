function [I2, F2, b] = Convert10to2(d,k)
% Inputs: d=decimal number, k=positive integer
% Outputs: 2 vectors I2 and F2 representing integral and fractional
%          parts of the resulting binary b up to k fractionals

I10=fix(abs(d));    % get integral part without sign
F10=abs(d)-I10;     % get fractional part without sign 

% Convert I10 to I2 by successive division by 2
if I10==0
    I2=0;
else
    I2=[ ];
    while I10>0
        q=fix(I10/2);
        r=I10 - 2*q ;   
        I2=[r I2];
        I10=q;
    end
end

% Convert F10 to F2 by successive multiplication by 2
if F10==0
    F2=0;
else
    F2=[];
    i=1;
    while F10>0 && i<=k
        G=2*F10;
        b=fix(G);
        F10=G-b;
        F2=[F2 b];
        i=i+1;
    end
end

% Concatenate to get b
b=[num2str(I2), '.', num2str(F2)];
if d<0
    b=['-',b];
end
b= strrep(b,' ',''); % removes spaces from a string (optional)
end