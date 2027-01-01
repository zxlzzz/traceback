# 透射式相位偏折术 / TPMD

> 让相机隔着镜片拍摄屏幕上相移的正弦条纹，一次性还原非球面与渐进多焦镜片的全孔径焦度分布图

**别名**　Transmissive Phase Measuring Deflectometry（TPMD）、Transmission Phase Deflectometric Method、透射偏折术、折射条纹偏折测量

**做了什么**　传统焦度计（Focimeter / Auto-lensmeter）大多是单点或少量离散点测量，面对曲率连续变化的非球面镜片或渐进多焦点镜片（PALs）时，无法快速拿到整片镜片的二维焦度分布图；而商用全场波前/莫尔镜片分析仪（如 Visionix VX40、Rotlex FreeForm Verifier）动辄数千至上万美元。透射式相位偏折术打破了“必须靠昂贵微透镜阵列或干涉仪才能做全场镜片检测”的假设：它直接用普通数字显示屏显示正弦相移条纹，让光线穿过待测镜片折射后被相机拍下，从条纹畸变相位一次性解算整片镜片的全孔径透射波前与二维光焦度（球镜、柱镜、像散与渐进通道）分布。

**实现机制**　显示屏先后切换多步相移的正弦条纹（例如五步相移），待测透明镜片置于屏幕与相机之间。光线经过镜片局部曲率与折射率梯度发生偏折，相机对比“无镜片参考相位”与“放入镜片后的畸变相位”，得到全视场每一点的光线偏折斜率场，再通过几何标定与光线追迹/波前拟合模型将其换算为局部球镜焦度与柱镜焦度。中科院长春光机所团队在 *Photonics* 2024（Wu et al.）中采用工业相机（ON-Semiconductor GO-5000，2560×2048，5 μm 像元，60 fps）配液晶屏与“直接线性变换（DLT）+ 针孔模型”混合标定，与商用 Visual Lens Mapper VM-2000 对比，中心球镜焦度误差约 1%、柱镜焦度误差约 0.7%；同一团队在 *Optics Express* 2026（Zhang et al.）中进一步将其拓展至大动态范围渐进多焦镜片（PALs）的透射波前与全孔径焦度分布同步测量。

**前提与限制**　
- **刚性实验台与离线几何标定**：现有论文均依赖固定光具座、刚性夹具与预先完成的相机-屏幕几何标定，需要严格控制镜片位置与无镜片参考帧对齐，任何手持抖动或未知摆位都会破坏相位差与光线追迹模型。
- **高度-斜率耦合与景深矛盾**：单相机单视角下，镜片轴向距离变化与局部焦度变化存在固有耦合；同时相机难以在镜片平面与屏幕平面之间同时完全合焦，文献常依赖远心镜头、辅助反射镜或专用光路抑制离焦卷积误差。
- **大动态范围与镜框遮挡**：强渐进片局部偏折大、条纹易拥挤；针对完整配装眼镜时，不透明镜框会切断镜片内外区域的相位连续性，单频相移无法直接确定镜片内部的绝对条纹级次。

**直接来源**　[Wu et al., Power Testing of Aspheric Lenses Based on Transmission Phase Deflectometric Method, Photonics 11(8), 756 (2024)（实验光路 GO-5000 相机配置、DLT+针孔标定与 VM-2000 对比误差 1% / 0.7%）](https://www.mdpi.com/2304-6732/11/8/756) · [Zhang et al., Simultaneous measurement of large dynamic range transmitted wavefront and full-aperture diopter distribution for progressive addition lenses based on optical deflectometry, Optics Express 34(7), 11923–11936 (2026)（渐进多焦镜片大动态范围透射波前与全孔径焦度同步测量）](https://opg.optica.org/oe/abstract.cfm?uri=oe-34-7-11923)

**证据范围**　仅检索并核对了上述两篇期刊论文的公开摘要与技术报道要点，未下载完整实验数据或在本地复现该光路。
