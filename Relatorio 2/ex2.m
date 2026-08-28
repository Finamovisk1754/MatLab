clear;
clc;
close all;


R = 2000;
tau = 2.5;
C = tau/R;
G = idtf(1/tau,[1 1/tau]);

fprintf('Capacitancia:\n');
fprintf('C = %.8f F\n',C);
fprintf('C = %.2f uF\n\n',C*1e6);
fprintf('Funcao de transferencia:\n');
fprintf('G(s) = 1 / (2.5s + 1)\n');
figure;
step(G,15);
grid on;
xlabel('Tempo (s)');
ylabel('Amplitude');
title('Resposta ao degrau do circuito RC');

Rteste = 100:100:10000;
tauteste = Rteste .* C;

%graficos
figure;
subplot(2,2,1);
plot(Rteste,tauteste,'LineWidth',1.5);
grid on;
xlabel('Resistencia R (\Omega)');
ylabel('Constante de tempo \tau (s)');
title('Escala comum');
subplot(2,2,2);
semilogy(Rteste,tauteste,'LineWidth',1.5);
grid on;
xlabel('Resistencia R (\Omega)');
ylabel('Constante de tempo \tau (s)');
title('Log no eixo vertical');
subplot(2,2,3);
semilogx(Rteste,tauteste,'LineWidth',1.5);
grid on;
xlabel('Resistencia R (\Omega)');
ylabel('Constante de tempo \tau (s)');
title('Log no eixo horizontal');
subplot(2,2,4);
loglog(Rteste,tauteste,'LineWidth',1.5);
grid on;
xlabel('Resistencia R (\Omega)');
ylabel('Constante de tempo \tau (s)');
title('Log nos dois eixos');