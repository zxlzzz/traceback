# Netflix LDFI / Molly

> 用仍然成功的请求找出备用路径，选择下一组故障

对多次成功执行分别记录依赖，寻找能同时打断这些路径的候选组合。新一次成功会补充先前未观察到的路径。

**条件与限制**　要能记录调用并独立判定任务成功。报错功能本身也可能失效。

[论文图 5](https://people.ucsc.edu/~palvaro/socc16.pdf#page=8) · [作者记录](https://netflixtechblog.com/automated-failure-testing-86c1b8bc841f)

[原调研记录](../20261230-072134-从成功反推组合故障.md) · 据原记录提取，证据范围与实测情况见原文。
