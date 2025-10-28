init();
    disp('SECTION 4 part 1');
    sigma = 0; omega = 3;
    mag_x = 6; theta_x = 30;
    t = linspace(0,5,1000);
    x = mag_x*cos(omega*t+theta_x); %x_t time function
    make_plot(t,x,'section 4 input part 1','t','x_t');

% enter the coefficients of the transfer function numerator and denominator
    num = [1 -2 1]; den = [1 2  16 18 2];
    [mag_y, theta_y] = forced_resp_solver ( num, den, mag_x, theta_x, sigma, omega )

% y_t time function, like x_t but with mag_y and theta_y
    y = mag_y * cos(omega*t + theta_y);
% plot y_t function
    make_plot(t,y,'section 4 response','t','y');