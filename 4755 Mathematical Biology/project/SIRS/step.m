function SIRV = step(parms, state)

beta = parms(1);
nu = parms(2);
gamma = parms(3);
sigma = parms(4);
f = parms(5);

S = state(1);
I = state(2);
R = state(3);
V = state(4);

H = (S > 0);

dS = gamma*R - sigma*H - beta*I*S;
dV = sigma*H - beta*I*V*(1 - f);

dI = beta*(S + V*(1 - f))*I - nu*I;
dR = nu*I - gamma*R;

SIRV = [dS; dI; dR; dV];
end

