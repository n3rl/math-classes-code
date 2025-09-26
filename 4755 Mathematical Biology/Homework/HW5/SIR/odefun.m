function xdot = odefun(t,x,q)
%ODEFUN Summary of this function goes here
%   Detailed explanation goes here

beta=q(1);
nu=q(2);
mu=q(3);
l=q(4);

S=x(1);
I=x(2);
R=x(3);

Sdot = -beta*S*I - mu*S + l*(S + I + R);
Idot = beta*S*I - nu*I - mu*I;
Rdot = nu*I - mu*R;


xdot = [Sdot; Idot; Rdot];
end

