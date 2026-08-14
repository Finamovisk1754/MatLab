dados = [12 18 10 25 15];

soma = sum(dados);
media = mean(dados);
maior = max(dados);
menor = min(dados);

fprintf('Soma: %.2f\n', soma);
fprintf('Media: %.2f\n', media);
fprintf('Maior valor: %.2f\n', maior);
fprintf('Menor valor: %.2f\n', menor);

contador = 0;

for i = 1:length(dados)
    if dados(i) >= media
        contador = contador + 1;
    end
end

fprintf('Valores maiores ou iguais a media: %d\n', contador);

fprintf('\n1 - Grafico de barras\n');
fprintf('2 - Grafico de pizza\n');

opcao = input('Escolha uma opcao: ');

switch opcao
    case 1
        bar(dados);
        title('Grafico de Barras dos Dados');

    case 2
        pie3(dados);
        title('Grafico de Pizza dos Dados');

    otherwise
        warning('Nenhum grafico foi criado.');
end

if contador > length(dados)/2
    fprintf('Maioria dos valores acima ou igual a media\n');
else
    fprintf('Menos da metade dos valores acima ou igual a media\n');
end