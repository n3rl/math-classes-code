function Y_sol = solveode(T_data,parms)


%T_data is time data points
%parms is vector of parameters [r, K, y0]

r=parms(1);
K=parms(2);
y0=parms(3);


% define the function f for the ode y' = f(t,y)
f = @(t,y) r*y*(1-y/K);


%solve! solvers include ode23, ode45, ode15s
[~,Y_sol] = ode23(f,T_data,y0);

end

