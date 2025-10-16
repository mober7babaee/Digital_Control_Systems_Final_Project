clear; close all; clc;

A = [0 1 0 0;
     0 0 0 10.3312;
     0 0 -575000 -75000;
     0 0 1000 -0.1333];

B = [0; 0; 2.5e6; 0];
C = [1 0 0 0];
D = 0;

sys_c = ss(A, B, C, D);

Ts = 0.01;   

sys_d = c2d(sys_c, Ts, 'zoh');   

[Ad, Bd, Cd, Dd] = ssdata(sys_d);

disp('Discrete-time A matrix:'); disp(Ad);
disp('Discrete-time B matrix:'); disp(Bd);
disp('C matrix:'); disp(Cd);
disp('D matrix:'); disp(Dd);

Cod = ctrb(Ad,Bd);
Obd = obsv(Ad,Cd);
rCod = rank(Cod);
rObd = rank(Obd);

fprintf('\nDISCRETE-TIME (Ts = %.5g s):\n', Ts);
fprintf('  rank(ctrb) = %d \n', rCod);
fprintf('  rank(obsv) = %d \n', rObd);
