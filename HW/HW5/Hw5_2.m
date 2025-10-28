syms s
Zp = simplifyFraction(5*1/(0.5*s)/(5+1/(0.5*s)))
Zin = simplifyFraction(2 + Zp)
H = simplifyFraction(2*(s+1.4)/(s+0.4))
[num,den] = numden(H)
opts = bodeoptions; opts.Grid = 'on';
opts.xlim = [0.001 100]; opts.ylim = {[-10 30], [-90 0]};
bode(sym2poly(num), sym2poly(den),opts)

%transfer func
TF = simplifyFraction(Zp/Zin)
H = simplifyFraction(1/(s+1.4))
[num,den] = numden(H)
opts = bodeoptions; opts.Grid = 'on';
opts.xlim = [0.001 100]; opts.ylim = {[-40 0], [-90 0]};
%bode(sym2poly(num), sym2poly(den),opts)
