clear; clc; close all;

Ts = 0.1;  
z = tf('z', Ts); % Define z as discrete-time TF variable

% Define Gd(z)
numerator = 0.1554*1.477*(z + 1.3054)*(z + 0.0105);
denominator = (z - 1)*z*(z - 0.2214);
Gd = numerator / denominator;

% Root locus
figure;
rlocus(Gd);
title(['Discrete-time Root Locus of G_d(z)  (T_s = ', num2str(Ts), ' s)']);
grid on; axis equal; hold on;

% Unit circle
theta = linspace(0, 2*pi, 500);
plot(cos(theta), sin(theta), '--', 'Color', [0.5 0.5 0.5], 'LineWidth', 1);

% Poles and zeros
p = pole(Gd);
z_zeros = zero(Gd);
plot(real(p), imag(p), 'xr', 'MarkerSize', 12, 'LineWidth', 2);
plot(real(z_zeros), imag(z_zeros), 'ob', 'MarkerSize', 10, 'LineWidth', 2);
for k = 1:length(p)
    text(real(p(k)) + 0.02, imag(p(k)), sprintf('P%d', k), 'FontSize', 10, 'Color', 'r');
end
for k = 1:length(z_zeros)
    text(real(z_zeros(k)) + 0.02, imag(z_zeros(k)), sprintf('Z%d', k), 'FontSize', 10, 'Color', 'b');
end

xlim([-1.5 1.5]); ylim([-1.5 1.5]);
legend('Root Locus', 'Unit Circle', 'Poles', 'Zeros', 'Location', 'best');
hold off;

% Convert to continuous with Tustin
Gw = d2c(Gd, 'tustin');  
figure;
margin(Gw);
grid on;

% Margins
[Gm, Pm, Wcg, Wcp] = margin(Gw);
fprintf('Gain Margin = %.2f dB at ω = %.3f rad/s\n', 20*log10(Gm), Wcg);
fprintf('Phase Margin = %.2f° at ω = %.3f rad/s\n', Pm, Wcp);
