# ALAFF 学习进度

用 MATLAB 学习《Advanced Linear Algebra: Foundations to Frontiers》，按教材周次记下手算过程、实验结果和待解决的问题。

**当前进度（2026-12-04）**　已整理前三周的笔记，下一项是第 4 周的线性最小二乘。[打开第 4 周任务](https://github.com/mingxuanyan07-lgtm/alaff-learning-log/issues/1)

| 教材周次 | 学习内容 | 进度 | 记录与材料 |
| --- | --- | --- | --- |
| Week 01 | 范数、误差与条件数 | 已整理笔记 | [数值实验记录](log.md#week-01) · [笔记 PDF](notes/week01-02.pdf) |
| Week 02 | 奇异值分解与 PCA | 已整理笔记 | [SVD 手算与论文案例](log.md#week-02) · [笔记 PDF](notes/week01-02.pdf) |
| Week 03 | Gram–Schmidt 与 Householder QR | 已整理笔记及脚本 | [实验记录](log.md#week-03) · [MGS 逐轮演示](MyWork/Week03/MGS_step_by_step.m) · [笔记 PDF](notes/week03.pdf) |
| Week 04 | 线性最小二乘 | 已列计划 | [直线拟合与三种解法 #1](https://github.com/mingxuanyan07-lgtm/alaff-learning-log/issues/1) |
| Week 05 | LU 与 Cholesky 分解 | 已列计划 | [主元选择与三角求解 #2](https://github.com/mingxuanyan07-lgtm/alaff-learning-log/issues/2) |
| Week 06 | 数值稳定性 | 已列计划 | [单、双精度对比 #3](https://github.com/mingxuanyan07-lgtm/alaff-learning-log/issues/3) |

## 阅读笔记与运行实验

GitHub 可以直接预览表中的 PDF。若要在浏览器中离线翻阅，可下载对应的 HTML 后打开。[第 1–2 周 HTML](notes/week01-02.html) · [第 3 周 HTML](notes/week03.html)

把 MATLAB 的当前文件夹设为本仓库根目录，运行下面的命令。命令窗口会依次显示每轮取出的列、投影坐标和更新后的剩余列。

```matlab
run('MyWork/Week03/MGS_step_by_step.m')
```

## 续记进度

学习时勾选对应 Issue 里的任务，在评论中记录例子、实际输出和还没想通的步骤。完成一周后，把结论和实验链接补进[学习日志](log.md)，更新上表并关闭该 Issue。后续周次可以沿用[每周学习记录模板](https://github.com/mingxuanyan07-lgtm/alaff-learning-log/issues/new?template=study-week.md)。

[ALAFF 在线教材](https://www.cs.utexas.edu/~flame/laff/alaff/ALAFF.html) · [官方作业仓库](https://github.com/ULAFF/ALAFF)
