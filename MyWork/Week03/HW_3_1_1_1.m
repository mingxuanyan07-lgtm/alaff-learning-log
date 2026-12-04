% ALAFF 作业 3.1.1.1：Vandermonde 矩阵及其条件数

m = 5000;                       % 采样点个数，也就是矩阵的行数
x = linspace(0, 1, m)';          % [0,1] 上等间距取点，再转成列向量
n_values = 2:10;                 % 分别考察 2 到 10 列的矩阵
kappa = zeros(size(n_values));   % 存放各个 n 对应的条件数

for idx = 1:numel(n_values)
    n = n_values(idx);
    X = zeros(m, n);
    X(:, 1) = ones(m, 1);        % 第一列：x^0 = 1

    for j = 2:n
        X(:, j) = x .* X(:, j-1); % 逐元素相乘，依次生成 x, x^2, ...
    end

    kappa(idx) = cond(X);        % 矩阵的 2-范数条件数
end

% 在命令窗口显示计算结果
results = table(n_values', kappa', ...
    'VariableNames', {'n', 'ConditionNumber'});
disp(results);

% 横轴为列数 n，纵轴用对数刻度显示条件数
figure;
semilogy(n_values, kappa, '-o', 'LineWidth', 1.5);
grid on;
xlabel('Number of columns n');
ylabel('\kappa_2(X)');
title('Vandermonde matrix: condition number');
