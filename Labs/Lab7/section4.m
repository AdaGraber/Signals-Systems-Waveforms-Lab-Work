clear;
close all;
init();
M = 31;
T = 2; % waveform period 2s
[m,cm] = create_cm_series(M); % create Fourier coefficients
t = 0:4/1000:4; % 1001 points from 0 sec to 4 sec
% original sawtooth
[y] = cm2yt(t,T,m,cm,M);
make_plot(t,y,'Sawtooth (original version)','t sec','y');
% windowed sawtooth
win = hamming(2*M+1)'; %Hamming window
cwin = cm.*win; %Windowed Fourier coefficients
[ywin] = cm2yt(t,T,m,cwin, M); % <---- Complete this line
make_plot(t,ywin,'Windowed sawtooth with 63 terms','t sec','y');