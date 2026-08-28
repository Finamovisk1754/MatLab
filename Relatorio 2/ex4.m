clear;
clc;
close all;


R1 = 1000;
tau1 = 1.2;

R2 = 2000;
tau2 = 2.8;

R3 = 3000;
tau3 = 3.9;

R4 = 5000;
tau4 = 7.0;

C1 = tau1/R1;
C2 = tau2/R2;
C3 = tau3/R3;
C4 = tau4/R4;


fprintf('C1 = %.8f F = %.2f uF\n',C1,C1*1e6);
fprintf('C2 = %.8f F = %.2f uF\n',C2,C2*1e6);
fprintf('C3 = %.8f F = %.2f uF\n',C3,C3*1e6);
fprintf('C4 = %.8f F = %.2f uF\n',C4,C4*1e6);

R = [R1 R2 R3 R4];
tau = [tau1 tau2 tau3 tau4];
C = [C1 C2 C3 C4];

figure;
plot3( ...
    R, ...
    tau, ...
    C, ...
    'o-', ...
    'LineWidth',1.5, ...
    'MarkerSize',7);

grid on;
xlabel('Resistencia R (\Omega)');
ylabel('Constante de tempo \tau (s)');
zlabel('Capacitancia C (F)');
title('Experimentos RC');
view(3);

G3 = idtf(1/tau3,[1 1/tau3]);
fprintf('\nExperimento 3:\n');
fprintf('G3(s) = 1 / (3.9s + 1)\n');

t = linspace(0,20,2001);
[y3,t3] = step(G3,t);

figure;
plot(t3,y3,'LineWidth',1.6);
grid on;
xlabel('Tempo (s)');
ylabel('Amplitude');
title('Resposta ao degrau - Experimento 3');

axZoom = axes( ...
    'Position',[0.55 0.28 0.30 0.30]);

idx = t3 <= 5;
plot( ...
    axZoom, ...
    t3(idx), ...
    y3(idx), ...
    'LineWidth',1.3);

grid(axZoom,'on');
xlim(axZoom,[0 5]);
xlabel(axZoom,'Tempo (s)');
ylabel(axZoom,'Amplitude');
title(axZoom,'Zoom: 0 a 5 s');