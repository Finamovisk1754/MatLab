medicao1 = input('Digite a primeira medição: ');
medicao2 = input('Digite a segunda medição: ');
medicao3 = input('Digite a terceira medição: ');

medicoes = [medicao1, medicao2, medicao3];

media = mean(medicoes);
maior = max(medicoes);
menor = min(medicoes);

fprintf('Média das medições: %.2f\n', media);
fprintf('Maior valor: %.2f\n', maior);
fprintf('Menor valor: %.2f\n', menor);

if media >= 8
    fprintf('Resultado alto\n');
elseif media >= 5
    fprintf('Resultado intermediário\n');
else
    fprintf('Resultado baixo\n');
end