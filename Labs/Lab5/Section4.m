clear;
close all;
syms s
C1 = 0.0047; R1 = 10;
ZC1 = 1/(s * C1);
Zin = (R1+ZC1);
Av4 = (R1/(Zin));

%convert symbolic equation to num and denom row vectors
[symNum,symDen] = numden(Av4)
num = sym2poly(symNum)
den = sym2poly(symDen)

% continous time model of transfer function
AvTF = tf(num,den)

%config options
opts = bodeoptions 
opts.Grid = 'on';
opts.FreqUnits = 'Hz';
opts.PhaseVisible = 'off';


figure
bode(AvTF, opts)
title('Section 4 Bode Diagram')
