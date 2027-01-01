# Kinetic Merge / kinetic-merge

> 一个分支搬走代码，另一分支新增的内容跟着迁移

Kinetic Merge 比较共同底稿和两个分支的片段，在文件被改名、拆分或删除时仍尝试把新增内容迁到目标位置。

**条件与限制**　重复片段可能被误认成搬迁。合并成功的提示不能替代检查结果。

[原始测试](https://raw.githubusercontent.com/sageserpent-open/kineticMerge/v1.27.0/core-library/src/test/scala/com/sageserpent/kineticmerge/core/SectionedCodeExtensionTest.scala#:~:text=forwardedMoveAnchorRetainsItsOwnMigratedSplice) · [错误案例](https://github.com/sageserpent-open/kineticMerge/issues/580)

[原调研记录](../20261230-071311-新增代码跟着搬家.md) · 据原记录提取，证据范围与实测情况见原文。
