# 投影裁布与织物对格排料基础

> 用开源投影标定替代打印拼贴纸样，结合织物亚像素周期检测与缝线感知纹理对齐，为真实面料排料提供底层几何与视觉组件

**别名**　Pattern Projector、Seam-Aware Texture Alignment、Fabric Repeat Detection、投影裁剪、织物对格排料

**做了什么**　手工与独立服装制作者在裁剪前长期依赖打印拼接 A0/A4 纸样并在布面上反复挪动试排。`Pattern Projector`（开源 Web 应用）打破了“必须打印纸样”的习惯，直接把 PDF 纸样经四角标定投影到切割垫上，但只处理纯几何轮廓、不读取真实面料纹理；学术侧 *Pattern Layout Optimization for Seam-Aware Texture Alignment*（OpenReview）探索了周期壁纸群纹理下联合移动 3D 网格缝线与 2D 排料以对齐纹理的方法，而 PLOS ONE（2026-02-05）给出了织物重复图案亚像素检测方法（召回率 96%、误差 < 0.5 px）。商业石材软件 `Slabkast`（$149/月）与 `Slabsmith` 则在刚性平板台面领域验证了“手机拍真实板材照片 + 四角透视矫正 + 对纹预览”的产品形态。

**实现机制**　
- `Pattern Projector` 通过在切割垫上校准投影四角单应性（homography）矩阵，实现 1:1 真实尺度 PDF 纸样显示与拼接；
- 织物重复图案检测（PLOS ONE 2026）基于自相关与亚像素峰值定位提取周期格纹/条纹的相位与步长；
- `OpenReview` 缝线感知纹理对齐将周期纹理相位约束耦合进 2D 排料优化中，但前提是规则合成周期纹理且允许在 3D 网格上调整缝线位置。

**前提与限制**　
- `Pattern Projector` 与国内常见工具（`布料架`、`SewGrader`、`PatternScan Pro`）均不接收真实面料实拍图，也不计算跨缝纹理贴合（`布料架` 2026-12 商店页明确注明“不包含对花对格”）。
- `OpenReview` 方案面向合成周期纹理与可移动缝线，不能直接用于**已有固定 PDF 纸样 + 含瑕疵/尺寸受限的真实余料实拍**。
- `Slabkast` / `Slabsmith` 仅面向刚性直边石材平板，没有服装曲面纸样的**缝份内缩（seam allowance offset）**与弧长重采样贴合问题。

**直接来源**　[Pattern Projector 开源仓库 README（仅投影标定与空白排版，无实拍纹理）](https://github.com/Pattern-Projector/pattern-projector-app/blob/main/README.md) · [Pattern Layout Optimization for Seam-Aware Texture Alignment（OpenReview PDF，周期纹理缝线对齐优化）](https://openreview.net/pdf/f23f1ee4bdf5b386b60dcefa58b4bddc45032163.pdf) · [PLOS ONE 2026-02-05 织物重复图案亚像素检测（召回率 96%、误差 <0.5 px）](https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0340797) · [Slabkast 产品页（$149/月，刚性石材手机拍照对纹预览）](https://sourceforge.net/software/product/Slabkast/)

**证据范围**　联网查阅了 `Pattern Projector` README、PLOS ONE 2026 论文页面、`Slabkast` 产品说明与 `OpenReview` 检索摘要；未完整通读 `OpenReview` 全文 PDF，也未在本地运行 `Pattern Projector` 源码。
