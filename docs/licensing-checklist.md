# 许可与商用检查清单

生图资料不能只看“能不能免费生成”。商用前至少检查四层授权。

## 四层授权

| 层级 | 要检查什么 | 例子 |
| --- | --- | --- |
| 工具许可证 | 工具是否可商用、是否有 copyleft、团队规模限制 | Remotion、A1111、ComfyUI、Diffusers |
| 模型权重许可证 | 权重是否可商用、是否可再分发、是否限制训练竞品 | FLUX、SDXL、SD 3.5、社区 LoRA |
| 输出使用权 | 平台是否允许商业使用输出，免费层是否公开或带水印 | Canva、Recraft、Ideogram、Leonardo |
| 第三方权利 | 人物、品牌、字体、模板、素材、商标风险 | logo、产品图、名人、品牌相似图 |

## 提交资料时记录

建议每个 AI 生成资产旁边保存一份 notes：

```yaml
asset: assets/brand/banner.png
date: 2026-06-28
tool: ComfyUI
model: FLUX.2 klein 4B
model_license: Apache-2.0
prompt: "..."
negative_prompt: "..."
seed: 123456
commercial_review: pending
notes: "direction draft only, not final logo"
```

## 红线

- 不把免费层生成的 logo 直接当最终商标。
- 不把非商业模型输出用于商业宣传，除非条款明确允许。
- 不提交 API key、OAuth token、平台 cookies。
- 不把带平台水印或 branding 的免费图当正式 README 图。
- 不用 Carbon 代码截图替代 README 中可复制的代码块。

## 最小合规流程

1. 查工具许可证。
2. 查模型许可证。
3. 查平台输出权利。
4. 记录 prompt / seed / 日期。
5. 对 logo / 品牌资产做相似性和商标检索。
6. 最终稿尽量转成可编辑源文件，例如 SVG、Figma、Affinity、draw.io。

