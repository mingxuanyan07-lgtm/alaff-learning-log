% ALAFF 作业 3.1.1.2：移位 Legendre 矩阵、条件数和正交性

m = 5000;
x = linspace(0, 1, m)';
n_values = 2:10;
kappa = zeros(size(n_values));
orth_error = zeros(size(n_values));

for idx = 1:numel(n_values)
    n = n_values(idx);
    X = zeros(m, n);
    X(:, 1) = ones(m, 1);        % P_0(x) = 1
    X(:, 2) = 2*x - 1;          % P_1(x) = 2x - 1

    % 用递推公式生成 P_2, ..., P_{n-1}
    % P_j 存在第 j+1 列，因为 MATLAB 的下标从 1 开始
    for j = 1:n-2
        X(:, j+2) = ((2*j+1)*(2*x-1).*X(:, j+1) ...
                     - j*X(:, j)) / (j+1);
    end

    kappa(idx) = cond(X);

    G = X' * X;                 % 各列两两内积构成的矩阵
    D = diag(diag(G));          % 只保留 G 的对角线，其他位置置零
    orth_error(idx) = norm(G - D, 2); % 题目要求报告的量
end

% 在命令窗口显示条件数和正交性检查结果
results = table(n_values', kappa', orth_error', ...
    'VariableNames', {'n', 'ConditionNumber', 'OffDiagonalNorm2'});
disp(results);

figure;
semilogy(n_values, kappa, '-o', 'LineWidth', 1.5);
grid on;
xlabel('Number of columns n');
ylabel('\kappa_2(X)');
title('Shifted Legendre matrix: condition number');
