A = [2 7 4 9;
     6 1 8 3];

B = zeros(size(A));

for j = 1:size(A,1)
    for i = 1:size(A,2)

        if A(j,i) > 5
            B(j,i) = A(j,i) * 2;
        else
            B(j,i) = A(j,i) + 5;
        end

    end
end

disp('Matriz A:');
disp(A);

disp('Matriz B:');
disp(B);

disp('Transposta de B:');
disp(B');

disp('Primeira linha de B:');
disp(B(1,:));

disp('Terceira coluna de B:');
disp(B(:,3));