A = [14 7 20 9 6 11 18 5];

B = zeros(size(A));
contador = 0;

for i = 1:length(A)
    if rem(A(i), 2) == 0
        B(i) = A(i);
        contador = contador + 1;
    else
        B(i) = 0;
    end
end

disp('Vetor B:');
disp(B);

fprintf('Quantidade de numeros pares: %d\n', contador);