syms s
R1 = 1; L1 = 4;
ZL = s*L1;
Zin = R1 + ZL
H = simplifyFraction(Zin)
[num,den] = numden(H)
opts = bodeoptions;
opts.Grid = 'on';
%opts.xlim = [0.001 100]; 
opts.ylim = {[-5 30]; [0 90]};
bode(sym2poly(num),sym2poly(den),opts)


