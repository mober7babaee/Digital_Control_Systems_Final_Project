clear; close all; clc;
s = tf('s');

% Continuous-time plant
G = 344.0218/(1.3320e-8*s^4 + 0.0077*s^3 + s^2);

% Continuous-time controller
C = (0.1393*s+0.223)/(s+10);

% Discrete-time variable
Ts = 0.01;   
z = tf('z', Ts);

% Discretized controllers
C_d_tustin  = c2d(C, Ts, 'tustin');
C_d_matched = c2d(C, Ts, 'matched');
C_d_digit   = 0.1554*(z-1)/(z-0.2214);

% Discrete plant (ZOH)
G_d = c2d(G, Ts, 'zoh');

% Closed-loop transfer functions
T1 = feedback(G_d*C_d_tustin, 1);
T2 = feedback(G_d*C_d_matched, 1);
T3 = feedback(G_d*C_d_digit, 1);

% Sensitivity functions (noise -> output)
S1 = feedback(1, G_d*C_d_tustin);
S2 = feedback(1, G_d*C_d_matched);
S3 = feedback(1, G_d*C_d_digit);

% Simulation parameters
Tfinal = 20;   
t = 0:Ts:Tfinal;
noise = 0.01*randn(size(t));

% Step + noise responses
y1 = step(T1, t) + lsim(S1, noise, t);
y2 = step(T2, t) + lsim(S2, noise, t);
y3 = step(T3, t) + lsim(S3, noise, t);

% === Plot each controller separately ===
figure(1);
plot(t, y1, 'r', 'LineWidth', 1.5); grid on;
legend('Controller 1 (Tustin)');
title('Case 2: Response to White Noise Injected in Feedback - Controller 1');
xlabel('Time (s)'); ylabel('Output');

figure(2);
plot(t, y2, 'b', 'LineWidth', 1.5); grid on;
legend('Controller 2 (Matched)');
title('Case 2: Response to White Noise Injected in Feedback - Controller 2');
xlabel('Time (s)'); ylabel('Output');

figure(3);
plot(t, y3, 'g', 'LineWidth', 1.5); grid on;
legend('Controller 3 (Digital)');
title('Case 2: Response to White Noise Injected in Feedback - Controller 3');
xlabel('Time (s)'); ylabel('Output');
