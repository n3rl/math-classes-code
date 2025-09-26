function SIRV = step(parms, state)

beta = parms(1);
nu = parms(2);
gamma = parms(3);
sigma1 = parms(4);
sigma2 = parms(5);
f1 = parms(6);
f2 = parms(7);

S = state(1);
I = state(2);
R = state(3);
V1 = state(4);
V2 = state(5);

HS = (S > 0);
HV1 = (V1 > 0);

dS = gamma*R - sigma1*HS - beta*I*S;
dV1 = sigma1*HS - beta*I*V1*(1 - f1) - sigma2*HV1;
dV2 = sigma2*HV1 - beta*I*V2*(1 - f2);

dI = beta*(S + V1*(1 - f1) + V2*(1 - f2))*I - nu*I;
dR = nu*I - gamma*R;

SIRV = [dS; dI; dR; dV1; dV2];
end

