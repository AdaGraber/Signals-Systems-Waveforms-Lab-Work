clear; % Remove variables from workspace
close all; % close all figures
syms s
k = 8; z = 0.05; p1 = 3; 
Av = k*(s+z)/((s+p1))

%convert symbolic equation to num and denom row vectors
[symNum,symDen] = numden(Av)
num = sym2poly(symNum)
den = sym2poly(symDen)

% continous time model of transfer function
AvTF = tf(num,den)

%config options
opts = bodeoptions 
opts.Grid = 'on';
opts.FreqUnits = 'rad/s';
opts.xlim = [10^-3 10^2];
opts.ylim = {[-30 30]};
opts.MagUnits = 'db';
opts.PhaseVisible = 'off';
opts.FreqScale = 'log';

figure
bode(AvTF, opts)
title('Section 2 Bode Diagram')

