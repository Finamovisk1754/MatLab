valor1 = input('Digite o primeiro valor: ');
valor2 = input('Digite o segundo valor: ');

fprintf('1 - Soma\n');
fprintf('2 - Subtracao\n');
fprintf('3 - Multiplicacao\n');
fprintf('4 - Divisao\n');

opcao = input('Escolha uma opcao: ');

switch opcao
    case 1
        resultado = valor1 + valor2;
        fprintf('Resultado: %.2f\n', resultado);

    case 2
        resultado = valor1 - valor2;
        fprintf('Resultado: %.2f\n', resultado);

    case 3
        resultado = valor1 * valor2;
        fprintf('Resultado: %.2f\n', resultado);

    case 4
        if valor2 == 0
            fprintf('A operacao nao pode ser realizada.\n');
        else
            resultado = valor1 / valor2;
            fprintf('Resultado: %.2f\n', resultado);
        end

    otherwise
        fprintf('Opcao invalida.\n');
end