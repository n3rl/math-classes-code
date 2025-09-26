format longg;

% define initial parameters for optimization search 
S0 = 0;
I0 = 0.2;
R0 = 0.3133333333333333333;
V0 = 1;
N = S0 + I0 + R0 + V0;

beta = 0.5;
nu = 0.25;
gamma = 0.5;
sigma = 0.05;
f = 0.5;

parms=[beta; nu; gamma; sigma; f];
init_state = [S0; I0; R0; V0];


%plot the optimal solution wit the data

T_span = 0:5:100;

Y_opt = solveode(T_span,parms,init_state);
plot(T_span,Y_opt, 'linewidth', 2)
legend("S", "I", "R", "V")

pos = -123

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