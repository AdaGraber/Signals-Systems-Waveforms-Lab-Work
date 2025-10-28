t = linspace(0,4*pi,201);
w = 0.5
phase = -1.0472
theta = w * t + phase;
y = (exp(1j*theta) + exp(1j*theta))/2;
make_plot(t,y,'Cosine wave of 60 degrees phase shift', 't', 'y');