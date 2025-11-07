clear;
close all;
init();
M = 15; % number of harmonics
T = 2; % waveform period 2s
[m,cm] = create_cm_series(M); % create fourier coefficients
t = 0:4/1000:4; % 1001 points from 0 sec to 4 sec
[y] = cm2yt(t,T,m,cm,M);

make_plot(t,y,'sawtooth to verify','t sec','y');