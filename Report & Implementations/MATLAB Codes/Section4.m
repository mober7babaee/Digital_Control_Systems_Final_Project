clear; close all; clc;

A = [ 0        1        0          0;
      0        0        0     10.3312;
      0        0  -575000   -75000;
      0        0     1000   -0.1333 ];
B = [0; 0; 2.5e6; 0];
C = [1 0 0 0];
D = 0;

Ts = 0.1;


sysc = ss(A,B,C,D);

% Discretize with ZOH
sysd = c2d(sysc, Ts, 'zoh');
[Ad, Bd, Cd, Dd] = ssdata(sysd);

% Discrete transfer function G(z)
[numd, dend] = ss2tf(Ad, Bd, Cd, Dd); 
numd = numd(:).';
Gd = tf(numd, dend, Ts);
disp('Discrete transfer function G_d(z):');
Gd

figure;
rlocus(Gd);
title(['Discrete-time Root Locus of G_d(z)  (T_s = ', num2str(Ts), ' s)']);
grid on; axis equal; hold on;

theta = linspace(0, 2*pi, 500);
plot(cos(theta), sin(theta), '--', 'Color', [0.5 0.5 0.5], 'LineWidth', 1);

p = pole(Gd)
z = zero(Gd)
plot(real(p), imag(p), 'xr', 'MarkerSize', 12, 'LineWidth', 2);
plot(real(z), imag(z), 'ob', 'MarkerSize', 10, 'LineWidth', 2);
for k = 1:length(p)
    text(real(p(k)) + 0.02, imag(p(k)), sprintf('P%d', k), 'FontSize', 10, 'Color', 'r');
end
for k = 1:length(z)
    text(real(z(k)) + 0.02, imag(z(k)), sprintf('Z%d', k), 'FontSize', 10, 'Color', 'b');
end
xlim([-3 1.5]); ylim([-1.5 1.5]);
legend('Root Locus', 'Unit Circle', 'Poles', 'Zeros', 'Location', 'best');
hold off;


Gw = d2c(Gd, 'tustin')  
figure;
margin(Gw);
grid on;
[Gm, Pm, Wcg, Wcp] = margin(Gw);
fprintf('Gain Margin = %.2f dB at ω = %.3f rad/s\n', 20*log10(Gm), Wcg);
fprintf('Phase Margin = %.2f° at ω = %.3f rad/s\n', Pm, Wcp);

fprintf('Stable gain interval (one-sided): 0 < K < %.6g\n', Gm);

wmin = 1e-4; wmax = 1e4;
wvec = logspace(log10(wmin), log10(wmax), 10000);
[mag, ~] = bode(Gw, wvec);
mag = squeeze(mag);
DC_gain = mag(1);
cutoff_mag = DC_gain / sqrt(2);
bw_idx = find(mag <= cutoff_mag, 1, 'first');

if isempty(bw_idx)
    fprintf('No -3 dB crossing found in the range.\n');
    BW = NaN;
else
    BW = wvec(bw_idx);
    fprintf('Bandwidth (-3 dB) = %.6g rad/s (%.6g Hz)\n', BW, BW/(2*pi));
end