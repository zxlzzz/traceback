# FM-Index / 压缩全文索引

> 从同一份压缩索引检索字串和取回原文片段

FM-Index 利用可逆重排及字符出现次数缩小匹配范围。原记录引用的实现还可以按位置抽取一段文本。

**条件与限制**　必须先用完整原文建立索引，逐步还原文本也有成本。

[命令行用例](https://github.com/mpetri/FM-Index#usage) · [片段恢复实现](https://github.com/mpetri/FM-Index/blob/master/FM.cpp#L371-L390)

[原调研记录](../20261230-070550-从搜索索引读回整本书.md) · 据原记录提取，证据范围与实测情况见原文。
