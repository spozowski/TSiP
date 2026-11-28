clc; clear; close all;

E = 210e9;
v = 0.28;

s = [100e6, 30e6, 0;
     30e6, 50e6, 20e6;
     0, 20e6, 25e6];


G = E/(2*(1+v));

ex = (1/E) * (s(1,1) - v*(s(2,2) + s(3,3)));
ey = (1/E) * (s(2,2)- v*(s(1,1) + s(3,3)));
ez = (1/E) * (s(3,3)- v*(s(1,1) + s(2,2)));

gxy = s(1,2)/G;
gxz = s(1,3)/G;
gyz = s(2,3)/G;

eps_matrix = [ex, gxy/2, gxz/2;
    gxy/2, ey, gyz/2;
    gxz/2, gyz/2, ez];

[Vec, Val] = eig(eps_matrix);

eps_eig = diag(Val);
[eps_sorted, idx] = sort(eps_eig, 'descend');

fprintf('\nOdkształcenia główne:\n');
fprintf('eps1 = %.6e\n', eps_sorted(1));
fprintf('eps2 = %.6e\n', eps_sorted(2));
fprintf('eps3 = %.6e\n', eps_sorted(3));

fprintf('\nKierunki główne (kolumny):\n');
disp(Vec(:, idx));

