%clear; close all; clc;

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

[G, H, C, D] = ssdata(sys_d);

Co = ctrb(G,H);
Ob = obsv(G,C);

K=[0 0 0 1]*inv(Co)*(G*G*G*G)
L=(G*G*G*G)*inv(Ob)*[0;0;0;1]
