clear;
clc;
close all;

t = 0:0.001:8;

nomes = {'A','B','C'};
a1 = [3 10 16];
a0 = [25 25 25];
num = [25 25 25];

Y = zeros(3,length(t));
polosSistema = cell(1,3);


for i = 1:3

    wn = sqrt(a0(i));
    zeta = a1(i)/(2*wn);
    K = num(i)/a0(i);

    polos = roots([1 a1(i) a0(i)]);
    tipo = tipoAmortecimento(zeta);

    Y(i,:) = respostaSegundaOrdem(t,K,wn,zeta);
    polosSistema{i} = polos;

    fprintf('\nSistema %s\n',nomes{i});
    fprintf('G_%s(s) = %.0f / (s^2 + %.1f s + %.0f)\n', ...
        nomes{i},num(i),a1(i),a0(i));
    fprintf('Frequencia natural wn = %.4f rad/s\n',wn);
    fprintf('Coeficiente de amortecimento zeta = %.4f\n',zeta);
    fprintf('Tipo = %s\n',tipo);
    fprintf('Ganho em regime permanente = %.4f\n',K);

    imprimePolos(polos);
end

figure;
plot(t,Y(1,:),'LineWidth',1.6);
hold on;
plot(t,Y(2,:),'--','LineWidth',1.6);
plot(t,Y(3,:),':','LineWidth',1.8);
grid on;
xlabel('Tempo (s)');
ylabel('Saida y(t)');
title('Questao 2 - Respostas ao degrau');
legend('Sistema A','Sistema B','Sistema C','Location','best');
hold off;

figure;
hold on;

for i = 1:3
    p = polosSistema{i};
    plot(real(p),imag(p),'x','MarkerSize',10,'LineWidth',1.8);
end

grid on;
xlabel('Parte real');
ylabel('Parte imaginaria');
legend('Sistema A','Sistema B','Sistema C','Location','best');
xlim([-16 1]);
hold off;

fprintf('\nSistema escolhido: SISTEMA B\n');
fprintf(['Justificativa: B e C nao apresentam sobressinal, ' ...
         'mas B possui resposta mais rapida.\n']);

% Comentario:
% O Sistema B e o mais adequado porque nao apresenta sobressinal
% e possui resposta mais rapida que o Sistema C.


function y = respostaSegundaOrdem(t,K,wn,zeta)

    if zeta < 1

        wd = wn*sqrt(1-zeta^2);
        phi = acos(zeta);

        y = K*(1 - ...
            exp(-zeta*wn*t)./sqrt(1-zeta^2).* ...
            sin(wd*t+phi));

    elseif abs(zeta-1) < 1e-12

        y = K*(1-exp(-wn*t).*(1+wn*t));

    else

        raiz = sqrt(zeta^2-1);

        p1 = -wn*(zeta-raiz);
        p2 = -wn*(zeta+raiz);

        A = K*p2/(p1-p2);
        B = -K*p1/(p1-p2);

        y = K + A*exp(p1*t) + B*exp(p2*t);

    end
end


function tipo = tipoAmortecimento(zeta)

    if zeta < 1
        tipo = 'Subamortecido';

    elseif abs(zeta-1) < 1e-12
        tipo = 'Criticamente amortecido';

    else
        tipo = 'Superamortecido';
    end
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