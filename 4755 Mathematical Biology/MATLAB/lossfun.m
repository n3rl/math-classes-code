function SSE = lossfun(Y_data, T_data, parms)
Y_sol = solveODE(T_data, parms);
SSE = sum((Y_data - Y_sol).^2);

end

