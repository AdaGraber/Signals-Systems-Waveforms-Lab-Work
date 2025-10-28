init();
    t = linspace(0,25,1000);
    num = [1];
    den = [2 2 1];
    yi = impulse(tf(num,den),t);
    make_plot(t, yi, 'section 3 pt1', 't', 'y')
    
    num_2 = [1]; den_2 = [2 -2 1];
    yi_2 = impulse(tf(num_2,den_2),t); 
    make_plot(t, yi_2, 'section 3 pt2', 't', 'y');