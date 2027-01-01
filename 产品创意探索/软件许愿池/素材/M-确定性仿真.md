# 多进程测试与确定性复现

> 可复现的并发测试在速度、宿主环境与覆盖范围间取舍

原记录比较了专用运行时、用户态拦截和虚拟机三种做法。Trigger.dev 的复盘说明，时钟和设备等多处细节都会改变下一次执行。

**条件与限制**　复现同一故障、执行覆盖相同和逐字节一致的要求各有区别。文中数据来自不同实验环境。

[FoundationDB 论文](https://www.foundationdb.org/files/fdb-paper.pdf) · [OpenThesis 仓库](https://github.com/openthesis/openthesis) · [Trigger.dev 复盘](https://trigger.dev/blog/making-firecracker-deterministic)

[原调研记录](../20261230-104630-确定性仿真与流形布尔.md) · 据原记录提取，证据范围与实测情况见原文。
