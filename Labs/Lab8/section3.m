init();
M = 200 ; % number of harmonics
T = 0.001; % waveform period
[m,cm] = create_cm_series(M,T); % create Fourier coefficients
t = -1e-3:2e-3/1000:2e-3; % 1001 points from -1 to 2 ms
[y] = cm2yt(t,T,m,cm,M);
make_stem(m,cm,'Spectrum','harmonic','Fourier coefficient');
make_plot(t,y,'square wave with 200 harmonics','t sec','y');