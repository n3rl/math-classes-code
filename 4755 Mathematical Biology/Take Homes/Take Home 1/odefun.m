function xdot = odefun(t, q, x)
% Computes the derivatives of our system
% x is a vector of the current values of y and C
% q is a vector of the parameters alpha1 and alpha2
alpha1 = q(1);
alpha2 = q(2);

y = x(1);
C = x(2);

yprime = alpha1*(C/(1+C))*y - y;
Cprime = -C/(1+C)*y - C + alpha2;

xdot = [yprime; Cprime];
end

