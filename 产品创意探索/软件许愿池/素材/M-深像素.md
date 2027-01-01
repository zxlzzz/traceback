# OpenEXR Deep Pixels / Nuke DeepMerge

> 渲染后改变前后关系，让角色穿进半透明烟雾

Deep EXR 为同一条视线保留多个深度样本。合成时重新排序或切分样本，烟雾可以一部分挡在人物前，一部分留在身后。

**条件与限制**　要在渲染时保留深度分层数据。普通平面图无法补出这些样本，改变视角或照明也另有代价。

[合成文档](https://learn.foundry.com/nuke/latest/content/comp_environment/deepcompositing/deep_compositing.html) · [OpenEXR 样本规范](https://openexr.com/en/latest/InterpretingDeepPixels.html)

[原调研记录](../20261229-232111-深像素免重渲穿插合成.md) · 据原记录提取，证据范围与实测情况见原文。
