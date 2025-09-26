Y_approx = solveODE(T, [0.1, 0.6, -0.3], 0.2);

% part (c) - commented so later code can run
% figure(2); clf;
% plot(T, Y_data, 'o');
% hold on
% plot(T, Y_approx);

% part (d)
min_this = @(parms) sum((solveODE(T, parms, 0.2) - Y_data).^2);
% min_this(0.1, 0.6, -0.3)

% part (e)
parms_opt = fminsearch(min_this, [0.1, 0.6, -0.3]);

figure(2); clf;
plot(T, Y_data, 'o');
hold on
plot(T, solveODE(T, parms_opt, 0.2));








%r0 = 1;
%K0 = 7000;
%y00 = 50;
%parms0 = [r0; K0; y00];

%min_this = @(parms) lossfun(Y_data, T_data, parms);
%parms_opt = fminsearch(min_this, parms0);

%Y_example = solveODE(T_data, parms_opt);
%figure(2); clf;
%plot(T_data, Y_example)
%hold on
%plot(T_data,Y_data,'o')
%hold off