mu=0.01;
[x1,x2]=meshgrid(-4:1/2/2:4,-4:1/2/2:4);
dx1=x2;
dx2=-mu*(x1.^2-1).*x2-x1;
r=sqrt(dx1.^2+dx2.^2);
quiver(x1,x2,dx1./r,dx2./r,1/2,"lineWidth",1);
hold on;
axis equal;
set(gca,"Fontsize",20);
axis([-4 4 -4 4]);

while true
    x0 = ginput(1);
    tspan =[0 60];
    [t,x]=ode45(@(t,x) odefcn(x,mu),tspan, x0);
    plot(x(:,1) , x(:,2), "LineWidth",3);
end

function dxdt = odefcn(x,mu)
dxdt = zeros(2,1);
dxdt(1) = x(2);
dxdt(2) = -mu*(x(1)^2 - 1)*x(2) - x(1);
end