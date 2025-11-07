clear;
close all;
init();
M = 8; % number of positive harmonics
m = -M:M;
% Fourier series coefficients for y(t) = A|sin(wo*t)|
A = 10;
cm = 2*A./(pi*(1-4*m.^2));
make_plot(m,cm,'coef of rect sine wave','harmonics','cm');
ind3 = find(m>=-3 & m<=3);
make_plot(m(ind3),cm(ind3),'sin coef, center 7 points','m','cm_part');
cm_power = abs(cm).*abs(cm);
make_plot(m,cm_power,'full wave sine power spectrum','harmonics','power');

zero_ind=find(M == 0);
pos_ind=find(M>= 1 & 8 <=M);
cm_pos_pwr=[cm_power(zero_ind) 2*cm_power(pos_ind)];
make_plot([0:M],cm_pos_pwr,'one sided power spectrum','m','power');

%prelab quiz
n=-5:5
A=2*n
ind1=find(n==-4 | (n>=-2 & n<=0))
A1 = A(ind1)

A2 = -10:2:8