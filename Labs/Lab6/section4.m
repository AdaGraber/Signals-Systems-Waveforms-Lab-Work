syms s
p = (2*pi*10000)/s;
H = simplifyFraction(((1.1424)/(p^2 + 0.6265*p + 1.1424)) * ((0.6265)/(p+0.6265)))
[num,den] = numden(H)
opts = bodeoptions;
opts.Grid = 'on';
opts.PhaseVisible = 'off';
opts.FreqUnits = 'Hz';
bode(sym2poly(num),sym2poly(den),opts)