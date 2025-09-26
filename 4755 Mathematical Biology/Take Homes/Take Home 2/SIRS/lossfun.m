function SSE = lossfun(I_data, tspan, parms, init_state)

I_sol = solveode(tspan, parms, init_state);

I_sol = I_sol(:, 2);

% use .^2 for element-wise squaring
SSE = sum((transpose(I_data) - I_sol).^2);


end