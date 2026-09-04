clear;
clc;
close all;

t = 0:0.001:8;

K = 1.8;
tau = 1.2;

polo = -1/tau;
tr = 2.2*tau;
ts = 4*tau;
ganhoDC = K;

fprintf('Ganho K = %.4f\n', K);
fprintf('Constante de tempo tau = %.4f s\n', tau);
fprintf('G(s) = %.4f / (%.4f s + 1)\n', K, tau);
fprintf('Polo = %.4f\n', polo);
fprintf('Tempo de subida = %.4f s\n', tr);
fprintf('Tempo de acomodacao = %.4f s\n', ts);
fprintf('Ganho em regime permanente = %.4f\n', ganhoDC);

% Degrau unitario
A1 = 1;
y1 = A1*K*(1-exp(-t/tau));

figure;
plot(t,y1,'LineWidth',1.6);
grid on;
xlabel('Tempo (s)');
ylabel('Saida y(t)');
title('Questao 1 - Degrau unitario');
legend('Entrada = 1','Location','best');

% Degrau de amplitude 2.5
A2 = 2.5;
y2 = A2*K*(1-exp(-t/tau));

valorFinal2 = A2*K;

fprintf('\nDegrau de amplitude 2.5\n');
fprintf('Novo valor final = %.4f\n', valorFinal2);

figure;
plot(t,y1,'LineWidth',1.6);
hold on;
plot(t,y2,'--','LineWidth',1.6);
grid on;
xlabel('Tempo (s)');
ylabel('Saida y(t)');
title('Questao 1 - Comparacao');
legend('Degrau = 1','Degrau = 2.5','Location','best');
hold off;

% Comentario 1:
% Quanto menor a constante de tempo, mais rapida e a resposta.

% Comentario 2:
% Quanto mais a esquerda estiver o polo no plano-s,
% mais rapida sera a resposta.