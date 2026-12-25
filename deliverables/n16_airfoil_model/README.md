# N16 — NACA 6420 上翼面共形 r4.2/r5 编码阵列 建模代码

## 模型

- 翼型：**NACA 6420**（4 位系列：m=0.06 @ p=0.40，t=0.20），**弦长 300 mm**
- 阵列：**16 × 16** 单元，周期 14 mm；沿上翼面**弧长**布置，**前缘对齐**（s = 0 → 224 mm，x/c = 0 → 0.676），展向 y = ±112 mm
- 单元：贴片半径 r = 5.0 mm (bit 0) / 4.2 mm (bit 1)，0.2 mm 厚壳（−0.02 ~ +0.18 mm 沿法线），
  基板 1.5 mm（εr 2.65, tanδ 0.0013），零厚度 PEC 地板在表面 −1.5 mm
- 无 wing body（数据集版本）；block=2 → 8×8 宏块（64 bit 随机码）→ 16×16 单元
- 求解：CST HF TLM，9–11 GHz，平面波 k=(0,0,−1)，E=(1,0,0)，
  7 个远场监视器：9, 9.6, 9.8, 10, 10.2, 10.4, 11 GHz
- 网格：~1.44 M 单元（视算例）

## 文件

| 文件 | 说明 |
|---|---|
| `r42r5_airfoil.py` | **核心建模代码**（自包含）：NACA 6420 上翼面弧长参数化 + 生成完整 CST VBA 宏 `build_vba(n_side=16, code=...)` |
| `view_airfoil.py` | 在 CST 里建模 + 网格 + 保存 `.cst`（`python view_airfoil.py 16`） |
| `run_airfoil_n16.py` | 对一个已建好的 `D:\META_r42r5_airfoil_NACA6420_n16.cst` 求解 + 导出 6 列复场 |
| `airfoil_batch.py` | 批量数据集驱动（1000 组，含断点续跑、自动清理 work 目录） |
| `run_bas_case.py` | 单个 `.bas` 宏的 CST 运行器（build → selfcheck → solve → export），由 batch 调用 |

## 快速用法（CST 2026 自带 Python）

```powershell
cd <本目录>
$py = "C:\Program Files\CST Studio Suite 2026\Python\python.exe"

# 1) 只生成 VBA 宏（.bas）
& $py r42r5_airfoil.py example_airfoil_n16.bas

# 2) 在 CST 里建模 + 网格 + 保存工程（默认存 D:\META_r42r5_airfoil_NACA6420_n16.cst）
& $py -u view_airfoil.py 16

# 3) 批量 1000 组（断点续跑）
& $py -u airfoil_batch.py --n 16 --count 1000 --out D:\dataset_r42r5_airfoil_n16 --seed 20261216

# 4) 20×20 版：只改 --n 20（会自动用 10×10 宏码、弧长 280 mm）
& $py -u airfoil_batch.py --n 20 --count 200 --out D:\dataset_r42r5_airfoil_n20 --seed 20261216
```

## 在 Python 里调用

```python
import r42r5_airfoil as A
vba = A.build_vba(n_side=16)              # 默认 16×16，CODE 随机 64 位宏码
vba = A.build_vba(n_side=16, code="0101...")   # 64 位二进制串或 "uniform0"/"uniform1"
open("case.bas", "w", encoding="ascii").write(vba)
```

`build_vba` 的参数：`n_side=16, chord=300.0, period=14.0, block=2, code=CODE, sub_h=1.5,
er=2.65, tan_d=0.0013, r0=5.0, r1=4.2, bg=15.0, patch_t=0.2, embed=0.02,
fmin=9.0, fmax=11.0, fmon=10.0, ff_step=2.0, freqs=(9,9.6,9.8,10,10.2,10.4,11),
mesh_steps=20, solver="tlm", run_solver=False, run_export=False, run_selfcheck=True`。

## 几何要点

- `AirfoilUpper(chord)`：NACA 6420 上翼面离散（余弦分布 20001 点）→ 弧长 s、切向 t、外法线 N
- 阵列中心 `s_c = n_side*period/2`（前缘对齐；s 从 0 起）
- 基板：沿 s 的偏移带 `S(s)` → `S(s) − 1.5·N`，Extrude 展向 224 mm
- 地板：`S(s) − 1.5·N` 的零厚度 PEC 片（两条 Polygon3D 曲线 Loft）
- 贴片：每个单元一块 0.2 mm 共形壳，用沿局部法线的 Cylinder 切出半径 r 的圆
- 自检：贴片体积 ≈ π r² t（r=5 → 15.708 mm³，r=4.2 → 11.084 mm³）
