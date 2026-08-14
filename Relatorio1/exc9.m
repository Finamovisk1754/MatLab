texto1 = input('Digite o primeiro valor: ', 's');
texto2 = input('Digite o segundo valor: ', 's');

disp('Primeiro texto:');
disp(texto1);

disp('Segundo texto:');
disp(texto2);

valor1 = str2num(texto1);
valor2 = str2num(texto2);

soma = valor1 + valor2;
multiplicacao = valor1 * valor2;

fprintf('Soma: %.2f\n', soma);
fprintf('Multiplicacao: %.2f\n', multiplicacao);

if soma > 20
    fprintf('Soma alta\n');
elseif soma == 20
    fprintf('Soma igual a 20\n');
else
    fprintf('Soma baixa\n');
end