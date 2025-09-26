function Y_sol = solveode(T_data,parms,init_state)

p = parms(1:4);
init_state = [init_state(1); init_state(2); parms(5); init_state(3)];
%T_data is time data points
%parms is vector of parameters [beta, alpha, nu, gamma]

% define the function f for the ode y' = f(t,y)
f = @(t,state) step(p, state);


%solve! solvers include ode23, ode45, ode15s
[~,Y_sol] = ode23(f,T_data,init_state);
end

