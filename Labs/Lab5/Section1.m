clear; % Remove variables from workspace
close all; % close all figures
syms s
k = 25; z = 7; p1 = 0.01; p2 = 200;
Av = k*(s+z)/((s+p1)*(s+p2))

%convert symbolic equation to num and denom row vectors
[symNum,symDen] = numden(Av)
num = sym2poly(symNum)
den = sym2poly(symDen)

% continous time model of transfer function
AvTF = tf(num,den)
bode(AvTF)
title('initial Bode plot')

opts = bodeoptions
% turn on a bode grid
opts.Grid = 'on';
figure
bode(AvTF, opts)
title('Grid On')

%set x and y limits
opts = bodeoptions;
opts.Grid = 'on';
opts.xlim = [10^-4 10^3];
opts.ylim = {[-60 60]; [-100 20]};
opts.FreqUnits = 'Hz';
figure
bode(AvTF, opts)
title('setting x and y limits')

%set magnitude plot
opts = bodeoptions;
opts.Grid = 'on';
opts.PhaseVisible = 'off';
opts.xlim = [10^-4 10^3];
opts.ylim = {[-60 60]};
opts.FreqUnits = 'Hz';
figure
bode(AvTF, opts)
title('Magnitude-only plot')