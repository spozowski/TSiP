clc; clear; close all;

sig_x = 100e6;      % Pa
sig_y = 50e6;      % Pa
tau_xy = -20e6;     % Pa
E = 200e9;         % Pa
v = 0.3;

G = E/(2*(1+v));

eps_x = (1/E) * (sig_x - v*sig_y);
eps_y = (1/E) * (sig_y - v*sig_x);

gamma_xy = tau_xy/G;

% Tensor odkształceń: pozadiagonalna składowa to gamma_xy/2
eps_matrix = [eps_x, gamma_xy/2;
    gamma_xy/2, eps_y];

[Vec, Val] = eig(eps_matrix);

eps_eig = diag(Val);
[eps_sorted, idx] = sort(eps_eig, 'descend');

fprintf('\nOdkształcenia główne:\n');
fprintf('eps1 = %.6e\n', eps_sorted(1));
fprintf('eps2 = %.6e\n', eps_sorted(2));

fprintf('\nKierunki główne (kolumny):\n');
disp(Vec(:, idx));

% Koło Mohra dla odkształceń


eps_avg = (eps_x + eps_y)/2;
radius = sqrt(((eps_x - eps_y)/2)^2 + (gamma_xy/2)^2);

eps1 = eps_avg + radius;
eps2 = eps_avg - radius;

theta = linspace(0, 2*pi, 360);
x_circle = eps_avg + radius*cos(theta);
y_circle = radius*sin(theta);

figure('Color', 'white');
plot(x_circle, y_circle, 'b-', 'LineWidth', 1.5); hold on;
plot([eps1, eps2], [0, 0], 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
plot(eps_avg, 0, 'kx', 'MarkerSize', 8, 'LineWidth', 2);
plot([eps_x, eps_y], [gamma_xy/2, -gamma_xy/2], ...
    'go', 'MarkerSize', 8, 'MarkerFaceColor', 'g');

xlabel('\epsilon (odkształcenia normalne)');
ylabel('\gamma/2 (odkształcenia postaciowe)');
title('Koło Mohra dla odkształceń');
axis equal;
grid on;

xline(0, 'Color', 'k', 'LineWidth', 1.2);
yline(0, 'Color', 'k', 'LineWidth', 1.2);


