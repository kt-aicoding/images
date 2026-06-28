# 本地 AI 生图

调研日期：2026-06-28

本地 AI 生图适合做 logo 方向稿、README banner 草图、宣传图探索和批量实验。工具免费不代表模型权重可商用，模型许可证需要逐个确认。

## 工具对比

| 工具 | 是否免费本地 | 许可证 | 适合场景 | 风险 |
| --- | --- | --- | --- | --- |
| ComfyUI | 是，模型另算 | GPL-3.0 | 节点式工作流、宣传图、批量生成、ControlNet、LoRA、FLUX | 学习成本高，插件和模型许可需分别检查 |
| Diffusers | 是，模型另算 | Apache-2.0 | Python 自动化、CI、后端 pipeline、模型实验 | 需要写代码和处理显存 |
| InvokeAI | 是，模型另算 | Apache-2.0 | 画布、局部修图、交互迭代 | 极复杂流程不如 ComfyUI 灵活 |
| Fooocus | 是，模型另算 | GPL-3.0 | 低门槛 SDXL 出图 | 项目进入 LTS，不适合作为新模型长期主线 |
| AUTOMATIC1111 | 是，模型另算 | AGPL-3.0 | SD 老生态、插件、LoRA | AGPL 对网络服务和修改分发更敏感 |
| Ollama image generation | 部分相关，实验性 | 工具 / 模型另查 | CLI 快速试验 | 不是当前最成熟的生图工作流 |
| stable-diffusion.cpp | 是 | MIT | C/C++ 本地扩散模型推理 | CPU 可跑但慢，适合轻量验证 |

## 模型许可重点

| 模型 / 家族 | 本地免费 | 商用判断 | 备注 |
| --- | --- | --- | --- |
| Stable Diffusion 1.5 | 是 | OpenRAIL，通常允许商业但有用途限制 | 老生态最大 |
| SDXL 1.0 | 是 | Open RAIL++，开放但有用途限制 | Fooocus / A1111 / ComfyUI 成熟 |
| Stable Diffusion 3.5 | 是 | Community License 有收入门槛 | 商用前看 Stability 最新条款 |
| FLUX.1 schnell | 是 | Apache-2.0 | 更适合免费商用方向 |
| FLUX.1 dev | 是 | 非商业或限制用途 | 不要简单标成可商用 |
| FLUX.2 klein 4B | 是 | Apache-2.0 | 适合本地探索 |
| FLUX.2 dev / 部分 9B | 是 | 可能非商业 | 逐个看模型卡 |
| 社区 LoRA / checkpoint | 取决于作者 | 必须逐个检查 | 常见限制包括不可商用、不可再分发、人物 / 风格限制 |

## 硬件经验

| 配置 | 可用范围 | 体验 |
| --- | --- | --- |
| NVIDIA 4GB VRAM + 8GB RAM | SD 1.5、轻量工作流 | 能跑但慢，分辨率受限 |
| NVIDIA 8GB VRAM + 16GB RAM | SDXL、部分低显存模式 | README 配图够用 |
| NVIDIA 12GB VRAM + 32GB RAM | SDXL、SD 3.5 Medium、部分 FLUX 工作流 | 推荐开发者桌面配置 |
| NVIDIA 16GB-24GB+ VRAM | 更复杂的 FLUX / ControlNet / 批量工作流 | 更稳定 |
| Apple Silicon | ComfyUI / InvokeAI / Diffusers 可用 | 统一内存越大越好 |
| CPU-only | 可验证流程 | 很慢，不适合高频迭代 |

## 推荐工作流

1. 用 ComfyUI 或 Diffusers 固定模型、seed、尺寸和 prompt。
2. 输出方向稿后，用 Inkscape / Figma / Affinity 做矢量整理。
3. README 图示优先重绘为 SVG，不直接放 AI 位图。
4. 在 `docs/image-notes.md` 记录模型、许可证、prompt、seed、日期。
5. 商业 logo / 品牌图必须做商标和相似性检查。

