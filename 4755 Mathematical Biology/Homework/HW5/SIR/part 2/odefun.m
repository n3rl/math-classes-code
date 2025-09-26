function xdot = odefun(t,x,q)
%ODEFUN Summary of this function goes here
%   Detailed explanation goes here

betai=q(1);
betae=q(2);
nu=q(3);

S=x(1);
E=x(2);
I=x(3);
R=x(4);

Sdot = -betai*S*I - betae*S*E;
Edot = betai*S*I + betae*S*E - nu*E;
Idot = nu*E - nu*I;
Rdot = nu*I;


xdot = [Sdot; Edot; Idot; Rdot];
end

