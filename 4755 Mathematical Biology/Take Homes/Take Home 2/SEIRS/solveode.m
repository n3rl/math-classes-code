function Y_sol = solveode(T_data,parms,init_state)
%T_data is time data points
%parms is vector of parameters [beta, alpha, nu, gamma]

% define the function f for the ode y' = f(t,y)
f = @(t,state) step(parms, state);


%solve! solvers include ode23, ode45, ode15s
[~,Y_sol] = ode23(f,T_data,init_state);
end

