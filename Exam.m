function [f]=Exam(t,y)

for i=1:length(t)
    f=t-sin(y(i));
end