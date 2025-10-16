clear;
clc;
Kp = 0.0233;       % Proportional gain
Kd = 0.0116;       % Derivative gain
Ts =0.1 ;      % Sampling time (seconds)

s = tf('s');
C_cont = Kp + Kd*s;

% Discretize using Tustin (bilinear) method
C_tustin = c2d(C_cont, Ts, 'tustin');

disp('Tustin Discretization:');
disp(C_tustin);

syms z
num = poly2sym(C_tustin.Numerator{1}, z);  
den = poly2sym(C_tustin.Denominator{1}, z); 
C_sym = num / den;

disp('Discretized PD Controller (Tustin Method):');
pretty(C_sym)

