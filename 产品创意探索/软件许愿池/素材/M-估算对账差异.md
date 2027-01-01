# Self-sizing IBLT / IBLTs Measure Before They Decode

> 第一轮对账失败，仍能估出第二张表需要多大

两边交换摘要后，即使差异太多无法逐项解码，计数波动也能帮助估计差异规模。第二轮可与第一张表联合解码。

**条件与限制**　需要两端处理完整数据并跨轮保持同一快照，查回具体记录的流量另计。

[论文中的观察](https://arxiv.org/pdf/2608.26537v4#page=3) · [联合解码源码](https://raw.githubusercontent.com/whitewum/self-sizing/master/code/cm-redis/src/main/java/io/github/selfsizing/iblt/core/IbltDecoder.java)

[原调研记录](../20261230-014900-失败对账表估算差异.md) · 据原记录提取，证据范围与实测情况见原文。
