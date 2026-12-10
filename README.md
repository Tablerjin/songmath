# SongMath

**SongMath** 是一套面向数学建模竞赛（MCM/ICM、国赛 CUMCM、华为杯、华中杯等）的全流程自动化 Agent Skills 套件。内置 **Typst + LaTeX 双引擎模板**、**科研矢量绘图规范**、**DrawIO 架构流程图绘制**、**O 奖级英文/中文论文排版规范**以及**端到端自动验证与逐页视觉验收**。

## 快速唤醒

安装完成后，只需在对话中附上赛题并直接发送：

> **宋老师，帮我完成这道赛题**

或者直接调用入口技能 `songmath`，系统将自动询问排版引擎与偏好，依次执行全部 5 个阶段并交付可提交 PDF。

## 完整工作流

| 阶段 | Skill | 核心任务 | 主要产物 |
| --- | --- | --- | --- |
| 0. 总控启动 | `songmath` | 唤醒入口、偏好确认、生成计划与待办 | `plan.md`, `todo.md` |
| 1. 赛题分析与建模 | `2analysis-modeling` | 子问题拆解、假设敏感性预检、参数校准、模型公式与算法设计 | `reports/ANALYSIS_MODELING_REPORT.md` |
| 2. 编程与数据绘图 | `3coding-visual` | 可复现 Python 求解、多随机种子验证、灵敏度分析与高清矢量图 | `code/`, `results/`, `figures/*.pdf`, `reports/RESULTS_REPORT.md` |
| 3. 架构与流程图 | `4drawio` | 绘制技术路线图、反馈机制图、模型架构图并无重叠导出 PDF | `figures/*.drawio`, `figures/*.pdf`, `reports/DRAWIO_REPORT.md` |
| 4. 竞赛论文撰写 | `5writing` | Typst / LaTeX 双引擎排版，内置 14 套中文 + 3 套英文竞赛模板 | `paper/` 及编译后 `paper/main.pdf` |
| 5. 自动验证验收 | `6verity` | 文本质量门禁、数值与约束一致性校验、编译与逐页视觉检查 | `reports/VERIFY_REPORT.md` |

此外还内置 4 个辅助技能：`doctor`（环境依赖检查）、`typst-author`（Typst 语法与排版参考）、`mathmodel-figure-templates`（科研绘图模板）、`mathmodel-to-ei`（数模论文改写为 IEEE 英文 EI 会议论文），以及共享规范库 `_references`。

## 内置 MCM/ICM O 奖级排版硬规范（Typst & LaTeX 双引擎）

- **纯黑经典学术配色**：全文正文、标题、目录、页眉、三线表及一页 Memo 统一纯黑，严禁彩色标题与蓝/绿表格底纹。
- **Summary Sheet 精细视觉定稿**：三栏顶对齐表头，题号与队伍控制号下移半格（`1.0em`），横线与大标题留白 `1.25em`，`Summary` 上下留白 `1.35em` / `1.05em`，含 5 个关键词严格控制在第 1 页单页内。
- **Contents 舒展满页**：第 2 页动态目录居中舒展铺满约 75%–88% 页高，标题零括号，不收录 Appendix 与 AI 报告。
- **全页连续页眉保障**：除第 1 页 Summary Sheet 外，从第 2 页目录、全部正文、Memo、参考文献、附录直至最末尾的 `Report on Use of AI` 每一页均保留统一纯黑顶部页眉（左侧 `Team #` + 右侧连续总页码 `Page X of Y` + `0.5pt` 细横线），严禁末尾 AI 报告丢失页眉或将右上角页码改写为文字。
- **全段统一首行缩进**：Typst 启用 `first-line-indent: (amount: 2em, all: true)`，LaTeX 加载 `indentfirst`，确保章节与摘要首段均规范缩进。
- **学术行文几乎不用小括号**：正文中缩写、数据补充、图表引用全部融入自然学术从句，小括号仅用于必要数学公式与编号。
- **紧密图文混排与舒展参考文献**：Typst 全局启用 `#set figure(placement: auto)` 消除页底大段留白；`References` 采用非紧凑列表留足呼吸间距。

## 安装方式

将 `songmath/` 目录放入你的 Agent 插件目录即可：

```bash
# Antigravity 全局插件目录
cp -R songmath ~/.gemini/config/plugins/songmath
```
