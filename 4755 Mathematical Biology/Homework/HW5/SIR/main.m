%%

tspan = 0:0.1:50;

S0=0.9;
I0=0.1;
R0=0;

x0 = [S0; I0; R0];

beta = 1;
nu = 0.3;
mu = 0.1;
l = 0.1;

parms=[beta; nu; mu; l];

%%

[~,X]=ode23(@(t,x) odefun(t,x,parms),tspan,x0);
figure(1);
set(gcf,'color','white')
plot(tspan,X,'LineWidth',2.5)
leg=legend('Susceptible','Infected','Recovered');
set(gca,'fontsize',16)
xlabel('Time')
ylabel('Population')
