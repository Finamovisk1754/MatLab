A = [5 12 7 3 9 14];

[soma, media] = analisa_vetor(A);

fprintf('Soma: %.2f\n', soma);
fprintf('Media: %.2f\n', media);

if media >= 8
    fprintf('Media elevada\n');
else
    fprintf('Media abaixo de 8\n');
end