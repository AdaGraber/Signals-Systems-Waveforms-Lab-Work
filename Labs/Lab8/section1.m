init();
M = 11 ; % number of harmonics
T = 0.001; % waveform period
[m,cm] = create_cm_series(M); % create Fourier coefficients
t = 0:2e-3/1000:2e-3; % 1001 points from 0 to 2 ms
[y] = cm2yt(t,T,m,cm,M);
make_stem(m,cm,'Spectrum','harmonic','Fourier coefficient');
make_plot(t,y,'square wave with 11 harmonics','t sec','y');