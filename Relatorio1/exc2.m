A = [3 8 2 10 5 7 1 6];

B = zeros(size(A));

for i = 1:length(A)
    if A(i) >= 6
        B(i) = A(i) * 2;
    else
        B(i) = A(i) + 3;
    end
end

disp('Vetor A:');
disp(A);

disp('Vetor B:');
disp(B);

fprintf('Soma de B: %.2f\n', sum(B));
fprintf('Media de B: %.2f\n', mean(B));
fprintf('Maior valor de B: %.2f\n', max(B));
fprintf('Menor valor de B: %.2f\n', min(B));