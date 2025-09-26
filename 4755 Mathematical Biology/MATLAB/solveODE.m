function Y_sol = solveODE(T_data, parms, y0)
% T_data is time data points
% parms is vector of parameters [a0, a1, a2, theta]
a0 = parms(1);
a1 = parms(2);
a2 = parms(3);

f = @(t, y) (a0 + a1*y + a2*y*y)*y;

[~, Y_sol] = ode23(f,T_data,y0);
end

