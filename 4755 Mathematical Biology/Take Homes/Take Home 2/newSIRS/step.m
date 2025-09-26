function SIR = step(parms, state)

beta = parms(1);
nu = parms(2);
gamma = parms(3);

S = state(1);
I = state(2);
R = state(3);

dS = gamma*R - beta*S*I;
dI = beta*S*I - nu*I;
dR = nu*I - gamma*R;

SIR = [dS; dI; dR];
end

