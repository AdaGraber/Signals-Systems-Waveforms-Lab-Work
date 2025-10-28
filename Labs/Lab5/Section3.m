clear;
close all;
syms s
C1 = 2; R1 = 5; R2 = 3;
ZC1 = 1/(s * C1);
Zp = (R2*ZC1)/(R2+ZC1);
Zin = (R1+Zp);
Av3 = (Zp/Zin);

%convert symbolic equation to num and denom row vectors
[symNum,symDen] = numden(Av3)
num = sym2poly(symNum)
den = sym2poly(symDen)

% continous time model of transfer function
AvTF = tf(num,den)

%config options
opts = bodeoptions 
opts.Grid = 'on';
opts.FreqUnits = 'Hz';

figure
bode(AvTF, opts)
title('Section 3 Bode Diagram')
