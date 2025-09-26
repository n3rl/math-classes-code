function SEIR = step(parms, state)

beta = parms(1);
alpha = parms(2);
nu = parms(3);
gamma = parms(4);

S = state(1);
E = state(2);
I = state(3);
R = state(4);

dS = gamma*R - beta*S*I;
dE = beta*S*I - alpha*E;
dI = alpha*E - nu*I;
dR = nu*I - gamma*R;

SEIR = [dS; dE; dI; dR];
end

