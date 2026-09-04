clear;
clc;
close all;


t = 0:0.001:8;

KA = 2;
tauA = 1.2;

poloA = -1/tauA;

trA = 2.2*tauA;

tsA = 4*tauA;

% Equipamento B - Segunda ordem
numB = 32;
a1B = 5.6;
a0B = 16;

wnB = sqrt(a0B);

zetaB = a1B/(2*wnB);

KB = numB/a0B;

polosB = roots([1 a1B a0B]);

% Degrau unitario
entrada1 = 1;

yA1 = entrada1*KA*(1-exp(-t/tauA));

yB1 = entrada1*respostaSegundaOrdem( ...
    t,KB,wnB,zetaB);

mB = metricasSegundaOrdem( ...
    t,yB1,KB,wnB,zetaB);

fprintf('\nQUESTAO 5\n');

fprintf('\nEquipamento A\n');

fprintf('G_A(s) = 2 / (1.2s + 1)\n');

fprintf('Polo = %.4f\n',poloA);

fprintf('Ganho permanente = %.4f\n',KA);

fprintf('Valor final = %.4f\n',KA);

fprintf('Tempo de subida = %.4f s\n',trA);

fprintf('Tempo de acomodacao = %.4f s\n',tsA);

fprintf('\nEquipamento B\n');

fprintf('G_B(s) = 32 / (s^2 + 5.6s + 16)\n');

imprimePolos(polosB);

fprintf('Ganho permanente = %.4f\n',KB);

fprintf('Valor final = %.4f\n',KB);

fprintf('Tempo de subida = %.4f s\n',mB.tr);

fprintf('Tempo de acomodacao = %.4f s\n',mB.ts);

fprintf('Frequencia natural = %.4f rad/s\n',wnB);

fprintf('Coeficiente de amortecimento = %.4f\n',zetaB);

fprintf('Tempo de pico = %.4f s\n',mB.tp);

fprintf('Primeiro pico = %.4f\n',mB.ypico);

fprintf('Sobressinal = %.4f %%\n',mB.Mp);

figure;

plot(t,yA1,'LineWidth',1.6);

hold on;

plot(t,yB1,'--','LineWidth',1.6);

grid on;

xlabel('Tempo (s)');
ylabel('Saida y(t)');


legend('Equipamento A','Equipamento B','Location','best');

hold off;

% Degrau de amplitude 1.5
entrada2 = 1.5;

yA2 = entrada2*KA*(1-exp(-t/tauA));

yB2 = entrada2*respostaSegundaOrdem( ...
    t,KB,wnB,zetaB);

valorFinalA2 = entrada2*KA;

valorFinalB2 = entrada2*KB;

fprintf('\nDegrau de amplitude 1.5\n');

fprintf('Valor final A = %.4f\n',valorFinalA2);

fprintf('Valor final B = %.4f\n',valorFinalB2);

figure;

plot(t,yA2,'LineWidth',1.6);

hold on;

plot(t,yB2,'--','LineWidth',1.6);

grid on;

xlabel('Tempo (s)');
ylabel('Saida y(t)');

title('Questao 5 - Degrau de amplitude 1.5');

legend('Equipamento A','Equipamento B','Location','best');

hold off;

% Comentario 1:
% O Equipamento B apresenta resposta mais rapida que o Equipamento A.

% Comentario 2:
% O Equipamento A nao apresenta sobressinal,
% enquanto o Equipamento B apresenta pequeno sobressinal.

% Comentario 3:
% Ambos possuem o mesmo ganho em regime permanente
% e atingem o mesmo valor final para a mesma entrada.


function y = respostaSegundaOrdem(t,K,wn,zeta)

    wd = wn*sqrt(1-zeta^2);

    phi = acos(zeta);

    y = K*(1 - ...
        exp(-zeta*wn*t)./sqrt(1-zeta^2).* ...
        sin(wd*t+phi));
end


function m = metricasSegundaOrdem(t,y,valorFinal,wn,zeta)

    m.td = primeiroCruzamento(t,y,0.50*valorFinal);

    wd = wn*sqrt(1-zeta^2);

    beta = acos(zeta);

    m.tr = (pi-beta)/wd;

    m.tp = pi/wd;

    m.Mp = exp((-zeta*pi)/sqrt(1-zeta^2))*100;

    m.ypico = valorFinal*(1+m.Mp/100);

    m.ts = 4/(zeta*wn);
end


function tc = primeiroCruzamento(t,y,nivel)

    idx = find(y >= nivel,1,'first');

    if isempty(idx)

        tc = NaN;

        return;
    end

    if idx == 1

        tc = t(1);

        return;
    end

    t1 = t(idx-1);
    t2 = t(idx);

    y1 = y(idx-1);
    y2 = y(idx);

    tc = t1 + (nivel-y1)*(t2-t1)/(y2-y1);
end


function imprimePolos(polos)

    fprintf('Polos:\n');

    for k = 1:length(polos)

        if abs(imag(polos(k))) < 1e-10

            fprintf('p%d = %.4f\n',k,real(polos(k)));

        else

            fprintf('p%d = %.4f %+.4fj\n', ...
                k,real(polos(k)),imag(polos(k)));

        end
    end
end