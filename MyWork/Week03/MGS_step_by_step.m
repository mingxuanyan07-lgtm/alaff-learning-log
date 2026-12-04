% ALAFF Week 3 · 逐轮观察修正 Gram-Schmidt（MGS）
% 算法中不加分号的行会在命令窗口显示结果。
A = [3 3 2;
     4 4 6;
     0 2 3];

[m,n] = size(A);
W = A;              % 在 W 上更新各列，保留原矩阵 A 供最后检查
Q = zeros(m,n);
R = zeros(n,n);

for k = 1:n
    fprintf('\n第 %d 轮\n', k);

    a1 = W(:,k)                  % 当前列剩下的部分
    rho11 = norm(a1)             % 它的长度
    if rho11 == 0
        error('第 %d 列的剩余向量为零，无法归一化。', k);
    end
    a1 = a1 / rho11              % 当前的单位方向
    Q(:,k) = a1;
    R(k,k) = rho11;

    if k < n                     % 最后一列的右边已经没有列了
        A2 = W(:,k+1:n)          % 查看右边各列更新前的值
        r12t = a1' * A2          % 每一列沿 a1 的坐标
        projection = a1 * r12t   % 每一列要减去的投影向量
        A2 = A2 - projection     % 查看减去投影后剩下的部分

        R(k,k+1:n) = r12t;       % 坐标存入 R 的第 k 行
        W(:,k+1:n) = A2;         % 写回 W，下一轮才能用到更新后的列
    end
end

disp('Q ='); disp(Q);
disp('R ='); disp(R);
disp('Q*R ='); disp(Q*R);
disp('Q''*Q ='); disp(Q'*Q);
