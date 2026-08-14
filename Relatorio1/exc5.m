soma = 0;
contador = 0;

while soma <= 4
    valor = rand;

    soma = soma + valor;
    contador = contador + 1;

    fprintf('Valor sorteado: %.4f | Soma atual: %.4f\n', valor, soma);
end

if contador > 8
    fprintf('Muitas repeticoes\n');
else
    fprintf('Poucas repeticoes\n');
end

fprintf('Total de repeticoes: %d\n', contador);