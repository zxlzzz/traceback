# Mesh / libmesh

> 让两页共享物理内存，程序仍使用原来的指针

当两页内存里仍在使用的对象恰好占据不同偏移，Mesh 能把内容合并并修改虚拟地址映射，归还一页物理内存。

**条件与限制**　存活对象位置重叠就不能这样合并，搬动期间也要处理并发写入。

[论文图 1](https://people.cs.umass.edu/~mcgregor/papers/19-pldi.pdf#page=2) · [测试案例](https://github.com/plasma-umass/Mesh/blob/master/src/testing/high_offset/high_offset_mesh_test.cc#L70-L116)

[原调研记录](../20261230-022557-指针不变内存合页.md) · 据原记录提取，证据范围与实测情况见原文。
