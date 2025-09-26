% BIOREACTOR MODEL

% set time over which experiment will occur
tspan = 0:0.2:25;

% set up initial conditions for the model
y0 = 1;
C0 = 1;

x0 = [y0; C0];

% set up parameters
alpha1_vec = 2:0.01:3;
for i = 1:length(alpha1_vec)
alpha1 = alpha1_vec(i);
alpha2 = 1;

q = [alpha1; alpha2];

% solve the ODE
[~,X] = ode23(@(t, x) odefun(t, q, x), tspan, x0);

figure(1);
plot(tspan, X, 'linewidth', 2);
legend('y','C','fontsize', 18)
axis([0 25 0 2])
pause(0.1)
end