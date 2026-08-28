clear;
clc;
close all;


M1 = 2;
B1 = 3;
M2 = 4;
B2 = 6;
G1 = idtf(1/M1,[1 B1/M1]);
G2 = idtf(1/M2,[1 B2/M2]);

fprintf('Sistema 1:\n');
fprintf('G1(s) = 1 / (2s + 3)\n');


fprintf('Sistema 2:\n');
fprintf('G2(s) = 1 / (4s + 6)\n');

t = linspace(0,20,2001);
[y1,t1] = step(G1,t);
[y2,t2] = step(G2,t);
F = ones(size(t));

%fig 1
figure;
plot(t1,y1,'LineWidth',1.6);
hold on;
plot(t2,y2,'LineWidth',1.6);
plot(t,F,'--','LineWidth',1.3);
grid on;
xlabel('Tempo (s)');
ylabel('Amplitude');

title('Resposta ao degrau dos sistemas massa-atrito');
legend( ...
    'Sistema 1', ...
    'Sistema 2', ...
    'Forca unitaria', ...
    'Location','best');

axZoom = axes( ...
    'Position',[0.55 0.50 0.30 0.30]);

idx = t <= 5;

plot(axZoom,t1(idx),y1(idx),'LineWidth',1.2);
hold(axZoom,'on');
plot(axZoom,t2(idx),y2(idx),'LineWidth',1.2);
plot(axZoom,t(idx),F(idx),'--','LineWidth',1);
grid(axZoom,'on');
xlim(axZoom,[0 5]);
xlabel(axZoom,'Tempo (s)');
ylabel(axZoom,'Amplitude');
title(axZoom,'Zoom: 0 a 5 s');

%fig2

figure;
subplot(2,1,1);
step(G1,20);
grid on;
xlabel('Tempo (s)');
ylabel('Amplitude');
title('Sistema 1');
subplot(2,1,2);
step(G2,20);
grid on;
xlabel('Tempo (s)');
ylabel('Amplitude');
title('Sistema 2');