format longg;

% define initial parameters for optimization search 
I0 = 0.024;
S0 = 1 - I0;
R0 = 0;

beta = 0.34;
nu = 0.21;
gamma = 0.06;

parms=[beta; nu; gamma; I0];
init_state = [S0; R0];

% define "helper" function to make lossfun univariate
min_this = @(parms) lossfun(I_data,tspan,parms,[1-parms(4), 0]);

% fminsearch(fun_to_min,starting_point)
parms_opt=fminsearch(min_this,parms);

%plot the optimal solution wit the data
T_span = 0:0.1:60;
Y_opt = solveode(T_span,parms_opt,init_state);
I_opt = Y_opt(:,2);


figure(2);
plot(tspan,I_data,'o','linewidth', 2)
hold on
plot(T_span,I_opt, 'linewidth', 2)
title('Optimal SIRS Model with Learned I_0', 'fontsize', 20)
ylabel('Proportion of Population Infected','fontsize', 12) 
xlabel('Time (days)','fontsize', 12) 
legend({'Given Data','Best-Fit Model'})
set(gca,'FontSize',12)
hold off

parms_opt

N = length(tspan);
SSE = lossfun(I_data, tspan, parms_opt, init_state)
AIC = N*(1+log(2*pi)) + N*log(SSE/N) + 2*4 + 2

%error in first 5 data points
sum((I_opt(1:20:100)-transpose(I_data(1:5))).^2)