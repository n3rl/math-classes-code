%%

tspan = 0:0.1:10000;

S0=0.99;
E0=0;
I0=0.01;
R0=0;

x0 = [S0; E0; I0; R0];

betai = 1;
betae = 1;
nu = 0.25;

parms=[betai; betae; nu];

%%

[~,X]=ode23(@(t,x) odefun(t,x,parms),tspan,x0);
figure(1);
set(gcf,'color','white')
plot(tspan,X,'LineWidth',2.5)
leg=legend('Susceptible','Exposed','Infected','Recovered');
title("\beta_E = " + string(betae) + ", \beta_I = " + string(betai))

%hold on
%plot(tspan, X(:,1)*(betai + betae)/nu)
%plot(tspan, 100*(X(:,2) + X(:,3)))

set(gca,'fontsize',16)
xlabel('Time')
ylabel('Population')

format longg;
X
