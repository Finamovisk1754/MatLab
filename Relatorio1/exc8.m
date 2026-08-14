A = [1 5 3 8;
     6 2 7 4];

B = zeros(size(A));

B = transforma_matriz(A, B);

disp('Matriz resultante B:');
disp(B);