format longg;

% define initial parameters for optimization search 
S0 = 0.75;
I0 = 0.25;
R0 = 0;
V10 = 0;
V20 = 0;
N = S0 + I0 + R0 + V10 + V20;

beta = 0.389;
nu = 0.3;
gamma = 3;
%sigma1 = 0.0472199;
sigma1 = 0.04;
sigma2 = 0;
f1 = 0.028;
f2 = 0.028;

parms=[beta; nu; gamma; sigma1; sigma2; f1; f2];
init_state = [S0; I0; R0; V10; V20];


%plot the optimal solution wit the data
T_span = 0:1:1000;

Y_opt = solveode(T_span,parms,init_state);
plot(T_span,Y_opt, 'linewidth', 2)
legend("S", "I", "R", "V1", "V2")

beta = beta*(1-f1);
f = 1-(1-f2)/(1-f1);
%f = f1;
A = (N - nu/beta)*(gamma/(gamma + nu));
B = ((gamma/(gamma + nu))*(nu/beta - N))^2 - 4*(gamma/(gamma + nu))*(sigma/beta)*(f/(1-f));
stuff = (1/f - 1)*0.25*beta*(gamma/(gamma + nu))*(N - nu/beta)^2

if B < 0
    disp("no S>0 found")
    A
    B
else
    pos = (A + sqrt(B))/2
    neg = (A - sqrt(B))/2
end

stuff*(1/f - 1) - sigma

newI = sigma/nu