# VPaint / Vector Animation Complex

> 色块共用边界，线条还能跨帧分裂或合并

VPaint 显式保存线和面之间的连接关系。相邻区域共享边，编辑时能一起变化。动画表示还允许在时间方向连接不同拓扑。

**条件与限制**　要先建立正确的共享和跨帧关系。复杂的大幅运动仍可能需要中间帧。

[软件主页](https://www.vpaint.org/) · [VAC 论文](https://www.borisdalstein.com/research/vac/vac.pdf)

[原调研记录](../20261229-232908-共享边与变拓扑矢量动画.md) · 据原记录提取，证据范围与实测情况见原文。
