init();
syms s R1 R2 C
Zc = 1/(s*C);
Zs = simplifyFraction(R2 + Zc)
H = simplifyFraction(Zs/(R1+Zs))
R1 = 4; R2 = 2; C = 3;