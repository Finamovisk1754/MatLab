clear;
clc;
close all;

t = 0:0.001:8;

nomes = {'A','B','C','D'};

zeta = [0.35 0.55 0.70 0.80];

wn = [6 5 4 3.2];

Y = zeros(4,length(t));

dados = struct([]);


for i = 1:4

    z = zeta(i);
    w = wn(i);

    a1 = 2*z*w;
    a0 = w^2;
    K = 1;

    polos = roots([1 a1 a0]);

    y = respostaSegundaOrdem(t,K,w,z);

    m = metricasSegundaOrdem(t,y,K,w,z);

    Y(i,:) = y;

    dados(i).polos = polos;
    dados(i).m = m;

    fprintf('\nConfiguracao %s\n',nomes{i});

    fprintf('zeta = %.4f\n',z);

    fprintf('wn = %.4f rad/s\n',w);

    fprintf('G_%s(s) = %.4f / (s^2 + %.4f s + %.4f)\n', ...
        nomes{i},w^2,a1,a0);

    imprimePolos(polos);

    fprintf('Maximo sobressinal = %.4f %%\n',m.Mp);

    fprintf('Tempo de subida = %.4f s\n',m.tr);

    fprintf('Tempo de pico = %.4f s\n',m.tp);

    fprintf('Tempo de acomodacao = %.4f s\n',m.ts);

    fprintf('Valor final = %.4f\n',K);
end

figure;

plot(t,Y(1,:),'LineWidth',1.5);

hold on;

plot(t,Y(2,:),'--','LineWidth',1.5);

plot(t,Y(3,:),':','LineWidth',1.8);

plot(t,Y(4,:),'-.','LineWidth',1.5);

grid on;

xlabel('Tempo (s)');
ylabel('Saida y(t)');


legend('A','B','C','D','Location','best');

hold off;

fprintf('\nRequisitos:\n');

fprintf('Sobressinal < 10%%\n');

fprintf('Tempo de acomodacao < 1.5 s\n');

validas = [];

for i = 1:4

    atende = dados(i).m.Mp < 10 && dados(i).m.ts < 1.5;

    if atende

        fprintf('Configuracao %s: ATENDE\n',nomes{i});

        validas(end+1) = i;

    else

        fprintf('Configuracao %s: NAO ATENDE\n',nomes{i});

    end
end

if ~isempty(validas)

    temposSubida = arrayfun(@(idx) dados(idx).m.tr, validas);

    [~,pos] = min(temposSubida);

    melhor = validas(pos);

    fprintf('\nMelhor configuracao: %s\n',nomes{melhor});

    fprintf(['Motivo: menor tempo de subida ' ...
             'entre as configuracoes validas.\n']);
end

% Comentario 1:
% O aumento do amortecimento reduz o sobressinal,
% mas pode tornar a resposta mais lenta.

% Comentario 2:
% A Configuracao C apresenta o melhor compromisso
% entre rapidez e os requisitos impostos.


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