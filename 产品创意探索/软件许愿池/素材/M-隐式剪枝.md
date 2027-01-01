# Fidget / The Prospero Challenge

> 越放大，局部需要计算的公式反而可能越短

Fidget 用区间运算判断隐式表达式在一块区域内的取值范围，删掉在这块区域不可能贡献结果的分支，细分后再判断。

**条件与限制**　区间估得太宽或表达式大量使用平滑融合时，能删掉的分支会减少。

[浏览器演示](https://www.mattkeeter.com/projects/fidget/demo/) · [Prospero 挑战](https://www.mattkeeter.com/projects/prospero/)

[原调研记录](../20261229-231645-卫星噪声测潮与区间剪枝.md) · 据原记录提取，证据范围与实测情况见原文。
