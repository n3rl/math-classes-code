filename = "bact_growth_01.csv";
step_size = 0.01;

format longg

%load in data
bact_data = table2array(readtable(filename));
T_data = bact_data(:, 1);
T_data = T_data*step_size;
Y_data = bact_data(:, 2);

% solve ode for some randomly guessed parameters and plot the solution
figure(1);
plot(T_data,Y_data)
hold on

% define initial parameters for optimization search 
r0 = 0.085;
K0 = 1030;
y00 = 1;


% plot initial params against data to see if it is a good fit
parms0=[r0; K0; y00];
plot(T_data, solveode(T_data, parms0))
hold off

% define "helper" function to make lossfun univariate
min_this = @(parms) lossfun(Y_data, T_data, parms);

% fminsearch(fun_to_min,starting_point)
parms_opt = fminsearch(min_this, parms0);

%%
%plot the optimal solution wit the data

Y_opt = solveode(T_data, parms_opt);

figure(2);
plot(T_data, Y_data, '.b', 'MarkerSize',15)
hold on
plot(T_data, Y_opt, 'linewidth', 3)
set(gca,'FontSize',20)
legend('Y_{data}','Y_{opt}','Location','NorthEastOutside', 'fontsize', 18);
hold off
title('Best-Fit Logistic curve for Model with step-size = ' + string(step_size))
xlabel('Time elapsed (hours)') 
ylabel('Number of Bacteria') 


% display the optimal parameters and SSE
parms_opt
SSE = lossfun(Y_data, T_data, parms_opt)