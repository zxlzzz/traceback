# DiffDeflectometry / 可微折射偏折自标定

> 把可微光线追迹放进偏折测量优化循环，不靠三坐标仪机械对准也能同时反求透镜参数与系统位姿

**别名**　DiffDeflectometry、Differentiable Refractive Deflectometry（KAUST VCC Imaging Lab · Congli Wang, Ni Chen, Wolfgang Heidrich）

**做了什么**　传统透射/折射偏折测量对光机装调精度要求极高，往往需要借助昂贵的三坐标测量机（CMM）或精密光学导轨预先测准相机、屏幕和待测透镜的相对位姿，否则很小的装配错位就会被误算成透镜面形误差。DiffDeflectometry 打破了“高精度偏折测量必须先完成精密机械标定”的假设：它把折射光路写成可微光线追迹器，直接从拍摄到的相移条纹落点误差反向传播梯度，在几秒内联合求解未知透镜面形参数与整个系统的空间位姿，实现无 CMM 自标定透镜检测。

**实现机制**　系统采用双相机透射偏折结构配合显示相移条纹的屏幕，由双视角打破单相机透射偏折的深度-斜率多解性。在 PyTorch 实现（`vccimaging/DiffDeflectometry`）中，软件用参数化曲面表示待测折射透镜，向前执行精确的可微光线追迹以预测屏幕落点（spot diagrams），再利用自动微分与阻尼最小二乘（damped least-squares）优化器，同时调整透镜曲率/非球面系数与相机-屏幕-透镜位姿参数，使模拟落点与实测相移解码坐标的残差收敛。仓库中的 `demo_experiments.py` 展示了迭代损失曲线、物理装调预览以及优化前后的屏幕落点图，单次优化可在普通 GPU 上数秒完成。

**前提与限制**　
- **仍依赖刚性双相机实验平台**：为了消除透射测量的位姿/深度歧义，论文与代码采用固定双相机加相移显示屏的台面方案，不支持单手机手持移动采集。
- **假设参数化单片透镜**：当前前向模型主要针对已知函数族的参数化单片透镜（球面、标准非球面及显式参数化自由曲面），难以直接表达任意非参数化的渐进通道局部微起伏、微透镜阵列（如离焦镜片）或带镜框遮挡的成品眼镜。
- **前向模型依赖与多表面复杂度**：重建精度受限于屏幕几何畸变、折射率与相机响应的建模准确度；多片复杂镜头内部反射与遮挡会增加可微求根的收敛难度。

**直接来源**　[Wang, Chen & Heidrich, Towards self-calibrated lens metrology by differentiable refractive deflectometry, Optics Express 29(19), 30284–30295 (2021)（DOI: 10.1364/OE.433237，双相机自标定框架与阻尼最小二乘联合求解）](https://opg.optica.org/oe/abstract.cfm?uri=oe-29-19-30284) · [GitHub 开源仓库 vccimaging/DiffDeflectometry（PyTorch 可微光线追迹器、fringe analyzer 与 demo_experiments.py）](https://github.com/vccimaging/DiffDeflectometry)

**证据范围**　仅查阅了论文元数据、摘要说明及 GitHub 仓库结构与说明，未在本地安装运行 `demo_experiments.py` 或复测实验误差。
