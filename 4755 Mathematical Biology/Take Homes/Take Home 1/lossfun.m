function SSE = lossfun(Y_data,T_data,parms)


Y_sol = solveode(T_data,parms);
% use .^2 for element-wise squaring
SSE = sum((Y_data - Y_sol).^2);


end