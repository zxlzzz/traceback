# RGB 光弹性与 LCD 偏振应力反演

> 利用彩色干涉条纹的 R/G/B 三通道响应查表与相位解包裹，把透明介质里的肉眼“彩虹带”反演为连续定量的全场光程差与主应力差分布

**别名**　RGB Photoelasticity、Three-Fringe Photoelasticity（TFP）、Digital Photoelasticity、LCD-based Photoelasticity、彩色数字光弹性、光弹性相位解包裹

**做了什么**　传统定量光弹性测试需要专用圆偏振光弹性仪（带 1/4 波片、单色钠灯/窄带 LED、旋转偏振架与标定工业相机），一套台式设备动辄数万至数十万元，而普通人把透明塑料/玻璃放在普通液晶显示器（LCD）前隔着偏振太阳镜观察时，只能肉眼看到随级次周期重复的“彩虹条纹”，既分不清这是第几级干涉，也读不出定量光程差。RGB 光弹性（Ajovalasit / Barone / Petrucci 等）与 LCD 偏振光弹性（*Optics Express* 2023）分别证明了两件事：① 在 0–3 个干涉级次内，白光或离散三峰光谱下的 R/G/B 组合具有可区分性，可通过查表（LUT）与空间解包裹反求全视场光程差 $\delta(x,y)$；② 液晶面板本身具备可控偏振调制能力，可部分替代昂贵的大口径 1/4 波片，实现大视场、低成本的透明件内部应力测量。

**实现机制**　受外载或加工残余应力作用的透明各向同性介质（PMMA 亚克力、PC 聚碳酸酯、玻璃、透明光敏树脂等）会产生应力双折射，两正交主应力方向的光程差满足应力-光定律 $\delta = C t (\sigma_1 - \sigma_2)$（$C$ 为材料应力光学系数，$t$ 为厚度）。线偏振光穿过受应力介质后再经过检偏器时，不同波长光因相位差 $\Delta\varphi(\lambda)=2\pi\delta/\lambda$ 产生相长/相消干涉。
- 在 RGB 查表法（[RGB photoelasticity applied to the analysis of membrane residual stress in glass](https://www.researchgate.net/publication/231148440_RGB_photoelasticity_applied_to_the_analysis_of_membrane_residual_stress_in_glass)，正文第 2 节）中，先建立已知光程差 $\delta$ 到相机 $(R, G, B)$ 的校准查表，再逐像素搜索最小颜色误差并结合空间连续性解开多级次周期模糊，在离散发射光谱光源下可分辨约 3 个干涉级次；连续加载条件下还可结合时间序列演化跟踪应力场增长（[Optics and Lasers in Engineering 100, 2018](https://www.researchgate.net/publication/319987770_Photoelastic_method_to_quantitatively_visualise_the_evolution_of_whole-field_stress_in_3D_printed_models_subject_to_continuous_loading_processes)）。
- 在基于 LCD 的椭圆偏振光弹性法（[Optics Express 31(17), 28161 (2023)](https://opg.optica.org/abstract.cfm?uri=oe-31-17-28161)，Fig. 2–3 与 Table 2）中，作者用三组相近波长 LED + LCD 面板输出两种椭圆偏振态，在检偏侧仍配合 1/4 波片与偏振片采集 12 幅相移图像，联立消去主应力方向角 $\theta$ 项，反求出高精度相位延迟 $\delta$（数值仿真误差 $0.36\times 10^5$，与传统六步相移圆偏振法吻合且效率翻倍）。

**前提与限制**　
- **标定光源与 1/4 波片依赖**：上述论文要么依赖预先标定好光谱响应的实验白光/三波长 LED 光源，要么仍在光路中保留了 1/4 波片与固定工业 CCD，无法直接套用到“未知型号笔记本 IPS-LCD + 手机相机 + 单片廉价线偏振膜”的零硬件标定场景。
- **线偏振场的等倾线混叠**：去掉 1/4 波片后，平面线偏振光场同时包含等色线（反映应力幅值 $\sigma_1-\sigma_2$）与等倾线（主应力方向与起偏器平行/垂直时出现的暗带），暗带会直接切穿彩色条纹，导致单帧 RGB 查表在暗带处失效。
- **级次上限与相机 ISP 失真**：白光/三峰 RGB 查表超过 3 个干涉级次后色彩饱和度快速退化；消费级手机相机的自动白平衡、伽马压缩与色彩矩阵会破坏物理光强线性关系，必须锁定 RAW/手动曝光并做设备级标定。

**直接来源**　[RGB photoelasticity applied to the analysis of membrane residual stress in glass（正文第 2 节 RGB LUT 公式与 3 级干涉上限）](https://www.researchgate.net/publication/231148440_RGB_photoelasticity_applied_to_the_analysis_of_membrane_residual_stress_in_glass) · [Elliptically polarized light photoelasticity based on LCD, Optics Express 31(17), 28161 (2023)（Fig. 2–3、Table 2 与 12 帧相移方案）](https://opg.optica.org/abstract.cfm?uri=oe-31-17-28161) · [Photoelastic method to quantitatively visualise whole-field stress in 3D printed models, Optics and Lasers in Engineering 100 (2018)（连续加载过程全视场应力演化）](https://www.researchgate.net/publication/319987770_Photoelastic_method_to_quantitatively_visualise_the_evolution_of_whole-field_stress_in_3D_printed_models_subject_to_continuous_loading_processes)

**证据范围**　仅联网阅读并核对了上述论文的公开页面摘要、公式片段与图表说明，未获取完整付费用全文，亦未在本地采集真机数据复现算法。
