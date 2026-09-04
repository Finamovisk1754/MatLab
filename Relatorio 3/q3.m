clear;
clc;
close all;


t = 0:0.001:8;

a1 = [2.8 6.5];
a0 = [16 25];
num = [16 25];

Y = zeros(2,length(t));
dados = struct([]);


for i = 1:2

    wn = sqrt(a0(i));
    zeta = a1(i)/(2*wn);
    K = num(i)/a0(i);

    polos = roots([1 a1(i) a0(i)]);

    y = respostaSegundaOrdem(t,K,wn,zeta);

    m = metricasSegundaOrdem(t,y,K,wn,zeta);

    Y(i,:) = y;

    dados(i).wn = wn;
    dados(i).zeta = zeta;
    dados(i).K = K;
    dados(i).polos = polos;
    dados(i).m = m;

    fprintf('\nSistema %d\n',i);
    fprintf('Valor final = %.4f\n',K);
    fprintf('Tempo de atraso (50%%) = %.4f s\n',m.td);
    fprintf('Tempo de subida = %.4f s\n',m.tr);
    fprintf('Tempo de pico = %.4f s\n',m.tp);
    fprintf('Valor do primeiro pico = %.4f\n',m.ypico);
    fprintf('Maximo sobressinal = %.4f %%\n',m.Mp);
    fprintf('Tempo de acomodacao = %.4f s\n',m.ts);
    fprintf('Frequencia natural = %.4f rad/s\n',wn);
    fprintf('Coeficiente de amortecimento = %.4f\n',zeta);

    imprimePolos(polos);
end

figure;
plot(t,Y(1,:),'LineWidth',1.6);
hold on;
plot(t,Y(2,:),'--','LineWidth',1.6);
grid on;
xlabel('Tempo (s)');
ylabel('Saida y(t)');
title('Questao 3 - Comparacao');
legend('Sistema 1','Sistema 2','Location','best');
hold off;

fprintf('\nRequisitos:\n');
fprintf('Sobressinal < 10%%\n');
fprintf('Tempo de acomodacao < 1.5 s\n');

for i = 1:2

    atende = dados(i).m.Mp < 10 && dados(i).m.ts < 1.5;

    if atende
        fprintf('Sistema %d: ATENDE\n',i);
    else
        fprintf('Sistema %d: NAO ATENDE\n',i);
    end
end

fprintf('\nSistema escolhido: SISTEMA 2\n');

% Comentario 1:
% O Sistema 1 possui maior oscilacao e maior sobressinal.

% Comentario 2:
% O Sistema 2 atende simultaneamente aos limites
% de sobressinal e tempo de acomodacao.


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