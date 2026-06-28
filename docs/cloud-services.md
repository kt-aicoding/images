# 云端 AI 生图与免费额度

调研日期：2026-06-28

免费额度变化很快，使用前必须以账号内展示和官方 pricing 为准。本页用于决策方向，不作为长期价格承诺。

## 总览

| 工具 | 免费情况 | API | 适合场景 | 商用注意 |
| --- | --- | --- | --- | --- |
| OpenAI Images | 通常按量计费，未见固定免费图像额度 | 有 | 自动化 banner、产品图、带文字视觉 | 输出权利不等于商标可注册 |
| Gemini / Nano Banana | 消费端可能免费试用，API 图像模型多为付费 | 有 | 信息图、多语言文字、宣传图 | 免费 / 付费层数据和额度不同 |
| FLUX / Black Forest Labs | Playground 可试，API 付费；部分权重可本地 | 有 | 高质量产品图、海报 | 不同 FLUX 权重许可证差异大 |
| Midjourney | 主要是订阅，无官方公开 API | 无官方公开 API | 高审美概念视觉 | 不适合官方 API 自动化 |
| Adobe Firefly | 有免费计划 / credits | 有企业向 API | 商业安全优先的素材 | partner models 需另查 |
| Canva AI | Free plan 有 AI 使用额度 | 无独立生图 API | 快速 banner、社媒图 | 模板 / 素材 / AI 输出授权组合复杂 |
| Figma AI | Starter 有 AI credits | 非独立生图 API | README 结构图、排版、mock | 更偏设计和原型 |
| Napkin AI | Free plan 有 credits，免费导出带品牌 | 未见公开按量 API | README 解释图、流程图 | 正式图建议付费去品牌 / 导 SVG |
| Ideogram | 免费每周 slow credits，免费图公开 | 有 | 字标、带文字海报 | 免费层不适合保密品牌 |
| Leonardo AI | 有免费层，API 新账号有试用 credit | 有 | 插画、概念图 | 免费层图像可能公开 / 可被平台使用 |
| Krea | Free 有每日 compute units | 未见清晰公开 API | 快速风格探索 | 商业 license 从付费层更明确 |
| Recraft | 免费层授权表述需复核 | 有 | 矢量风 logo、图标 | 免费层不建议商用定稿 |

## 实用判断

零预算试稿：

- Napkin Free：README 解释图和流程图。
- Figma Starter：结构图、布局、mock。
- Canva Free：快速 banner 和社媒尺寸。
- Ideogram Free / Krea Free：视觉方向探索。

API 自动化：

- OpenAI Images
- Gemini image generation
- Black Forest Labs FLUX
- Ideogram API
- Leonardo API
- Recraft API

不建议作为自动化主线：

- Midjourney：无官方公开 API。
- Canva / Figma / Napkin / Krea：更偏产品内创作，不适合作为稳定公开按量 API 规划。
- 免费层 Recraft / Krea：商用授权不够稳，不建议直接定稿。

## Logo 与品牌图

生成式工具可以做方向稿，但最终 logo 应该：

- 人工矢量重绘。
- 做相似图和商标检索。
- 避免直接使用模板素材和不可独占素材。
- 保存生成记录和授权截图。

