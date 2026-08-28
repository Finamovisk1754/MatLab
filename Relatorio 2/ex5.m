clear;
clc;
close all;

M = 3;
B = 5;
GA = idtf(1/M,[1 B/M]);
fprintf('SISTEMA A - CAIXA BRANCA\n');
fprintf('GA(s) = 1 / (3s + 5)\n');


R = 1500;
tau = 3;
C = tau/R;
GB = idtf(1/tau,[1 1/tau]);
fprintf('\nSISTEMA B - CAIXA CINZA\n');
fprintf('Capacitancia = %.8f F\n',C);
fprintf('Capacitancia = %.2f uF\n',C*1e6);
fprintf('GB(s) = 1 / (3s + 1)\n');


tC = (0:20)';

uC = [ ...
    0 0 0 ...
    1 1 1 1 1 1 1 ...
    1 1 1 1 1 1 1 ...
    1 1 1 1 ...
];
yC = [ ...
    0.010 ...
    0.006 ...
    0.012 ...
    0.018 ...
    0.408 ...
    0.706 ...
    0.934 ...
    1.103 ...
    1.229 ...
    1.322 ...
    1.391 ...
    1.441 ...
    1.479 ...
    1.505 ...
    1.526 ...
    1.540 ...
    1.551 ...
    1.558 ...
    1.564 ...
    1.568 ...
    1.571 ...
];
uC = uC(:);
yC = yC(:);
Ts = 1;

dadosC = iddata(yC,uC,Ts);
GC = tfest(dadosC,1,0);
fprintf('\nSISTEMA C - CAIXA PRETA\n');
fprintf('Funcao de transferencia estimada:\n');
figure;
%syst 1
subplot(3,1,1);
step(GA,20);
grid on;
xlabel('Tempo (s)');
ylabel('Amplitude');
title('Sistema A - Caixa Branca');
subplot(3,1,2);
%syst 2
step(GB,20);
grid on;
xlabel('Tempo (s)');
ylabel('Amplitude');
title('Sistema B - Caixa Cinza');
subplot(3,1,3);
step(GC,20);
grid on;
xlabel('Tempo (s)');
ylabel('Amplitude');
title('Sistema C - Caixa Preta');
figure;
subplot(2,1,1);
stairs(tC,uC,'LineWidth',1.5);
grid on;
xlabel('Tempo (s)');
ylabel('Entrada u');
title('Entrada do Sistema C');
subplot(2,1,2);
plot(tC,yC,'o-','LineWidth',1.3);
grid on;
xlabel('Tempo (s)');
ylabel('Saida y');
title('Saida do Sistema C');
figure;
compare(dadosC,GC);
grid on;

% Caixa branca:
% O Sistema A possui modelo fisico conhecido
% e todos os seus parametros sao conhecidos.

% Caixa cinza:
% O Sistema B possui estrutura fisica conhecida,
% mas utiliza parametro obtido experimentalmente.

% Caixa preta:
% O Sistema C e identificado somente a partir
% dos dados experimentais de entrada e saida.