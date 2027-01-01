# Escher Tile Deformation / 闭式周期嵌片变形

> 用曼哈顿指数核把无穷周期晶格的叠加化为闭式几何级数，拖动单一手柄即可按 17 种壁纸群实时变形嵌片边界与内部纹理而不撕裂接缝

**别名**　Escher Tile Deformation via Closed-Form Solution、Wallpaper Group Closed-Form Deformation、埃舍尔嵌片闭式变形、四方连续实时变形

**做了什么**　在 SIGGRAPH 2025 论文与 Emerging Technologies 现场演示中，Crane He Chen（ILM）与 Vladimir G. Kim（Adobe Research）推翻了“要让无缝平铺图案在拖拽时不裂开、不重叠，就只能只改外边界（如 Conway's Magic Pen / KaleidoTile）或对大邻域网格反复跑慢速数值优化（如 ARAP / BBW）”的旧假设。他们把任意 17 种壁纸群（wallpaper groups）的周期对称变形写成 $O(1)$ 闭式公式：用户在无缝图案上拖一个控制点，四周无穷平铺的嵌片边界与内部纹理会像“无限时钟”（论文 Fig. 4）一样在交互帧率下同步咬合变形。

**实现机制**　将壁纸群对称性拆解为两层：① 晶格基本域内由旋转锥点（cone points）与镜面反射线生成的有限基本向量组；② Bravais 晶格（正方/矩形、六方、单斜等）上的无穷平移叠加。选用可分离的曼哈顿指数衰减核 $c = 2^{-(\sigma|x-n|+\sigma|y-m|)}$ 后，无穷晶格求和收敛为简单的几何级数闭式解（论文 Eq. 5 正方/矩形晶格、Eq. 11 六方晶格、Eq. 14 单斜晶格），无需解大型稀疏线性方程组即可在任意像素分辨率下实时求值；论文 Fig. 3 对比了 ARAP 变形直接撕裂周期接缝的效果，§5（Fig. 12）展示了两个手工将高对称群降级为子群的案例。

**前提与限制**　
- **无单射性（防翻折）保证**：论文 §6 与作者项目页“Interesting Unsolved Problems”明确承认，大幅拖拽手柄时位移场可能发生局部自交翻折（雅可比行列式 $\det(I + J_\mathbf{u}) \le 0$），破坏图案与可切割性。
- **子群降级缺乏系统支持**：从高对称壁纸群（如 `*442`）松绑到低对称子群（如 `4*2` → `*2222`）仅在论文里给出手工示意，缺少面向创作者的交互式子群切换状态机。
- **核函数岭线与制造约束缺失**：论文 §4.3 提到曼哈顿核在强局部拉扯下可能沿晶格轴线出现轻微折痕感；同时原方法不考虑激光切割/陶瓷拼砖/饼干模所需的最小筋宽与刀缝（kerf）约束。

**直接来源**　[Escher Tile Deformation via Closed-Form Solution（arXiv:2506.23388v1 HTML，Fig. 3 对比 ARAP、Fig. 4 无限时钟、Eq. 5/11/14 闭式解、§5 Fig. 12 子群降级、§6 局限性）](https://arxiv.org/html/2506.23388v1) · [作者项目页（Interesting Unsolved Problems 段落）](https://cranehechen.com/proj_escher_tile.html) · [相关 C++ 示例主页（escher-tile-deformer-examples）](https://github.com/Nowwin)

**证据范围**　联网全文阅读了 `arXiv:2506.23388v1` HTML 版与作者项目页，核对了 `Nowwin` 仓库说明；未下载编译 C++ 示例代码，未核对仓库具体 License 文件。
