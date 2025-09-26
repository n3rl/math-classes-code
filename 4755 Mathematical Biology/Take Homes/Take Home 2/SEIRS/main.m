format longg;
load("infection_data_TH2.mat");

% define initial parameters for optimization search 
S0 = 0.95;
E0 = 0;
I0 = 0.05;
R0 = 0;

beta = 0.7097;
alpha = 0.1925;
nu = 0.2748;
gamma = 0.06469;

parms=[beta; alpha; nu; gamma];
init_state = [S0; I0; E0; R0];

% define "helper" function to make lossfun univariate
min_this = @(parms) lossfun(I_data,tspan,parms,init_state);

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
title('Optimal SEIRS Model', 'fontsize', 20)
ylabel('Proportion of Population Infected','fontsize', 12) 
xlabel('Time (days)','fontsize', 12) 
legend({'Given Data','Best-Fit Model'})
set(gca,'FontSize',12)
hold off

parms_opt

N = length(tspan);
SSE = lossfun(I_data, tspan, parms_opt, init_state)
AIC = N*(1+log(2*pi)) + N*log(SSE/N) + 2*(4 + 1)

%error in first 5 data points
sum((I_opt(1:20:100)-transpose(I_data(1:5))).^2)


