# 工具总览

调研日期：2026-06-28

## README / 文档配图

| 工具 | 免费 / 许可证 | 适合场景 | 备注 |
| --- | --- | --- | --- |
| SVG 模板 | Web 标准 | README 架构图、状态卡、命令速查 | 最可维护，适合直接提交 |
| macOS `sips` | 系统工具 | SVG 转 PNG 预览 | macOS 自带，适合轻量验证 |
| Satori | MPL-2.0 | JSX / HTML-like 生成 SVG | 适合统一生成 README banner |
| resvg-js | MPL-2.0 | SVG 转 PNG | 可替代系统渲染器 |
| Sharp | Apache-2.0 | 图片压缩、resize、格式转换 | 适合批处理产物 |
| Playwright | Apache-2.0 | 网页截图、复杂 CSS 渲染 | 需要固定浏览器、OS 和字体环境 |
| html-to-image | MIT | 浏览器内 DOM 导出图片 | 更适合前端运行时 |
| node-html-to-image | Apache-2.0 | Node 中 HTML 转图 | 基于 Puppeteer，体积较大 |
| hyperHTML | ISC | HTML / DOM 模板 | 不是生图工具，可配合截图管线 |
| VHS | MIT | 终端录制 GIF / MP4 | CLI 项目 README 很适合 |
| Carbon / carbon-now-cli | MIT | 代码截图 | README 正文仍应保留可复制代码块 |

## 图示与流程图

| 工具 | 免费 / 许可证 | 适合场景 | 备注 |
| --- | --- | --- | --- |
| Excalidraw | MIT | 手绘风流程图 | 保存源文件再导出 SVG |
| draw.io / diagrams.net | Apache-2.0 | 可视化流程图、架构图 | 图标 / stencil 可能有额外条款 |
| D2 | MPL-2.0 | 文本生成现代架构图 | GitHub README 不原生渲染，需预导出 |
| Graphviz | EPL-2.0 | 自动布局、依赖图、状态机 | 审美需要调样式 |
| PlantUML | 多许可证 | UML、时序图、C4 | 需要 Java，注意发行许可证 |
| Kroki | MIT | 多图示 DSL 统一渲染 | 私有图和 CI 建议自托管 |

## 视频和动态资产

| 工具 | 免费情况 | 适合场景 | 备注 |
| --- | --- | --- | --- |
| Remotion | 条件免费 | 视频、动态封面、发布素材 | 个人、小团队和非营利更适合；公司规模需看许可证 |
| VHS | MIT | CLI / TUI 录制 | `.tape` 文件可版本管理 |
| ffmpeg | LGPL / GPL 取决于构建 | 转码、压缩、拼接 | 注意本机安装版本的编译选项 |

## 选择建议

| 场景 | 推荐 |
| --- | --- |
| CLI README 第一屏 | SVG banner + 短 GIF |
| 解释配置流向 | SVG / D2 / draw.io |
| 展示真实终端使用 | VHS |
| 展示 Web UI | Playwright screenshot |
| 做发布视频 | Remotion 或手写 HTML + Playwright frames + ffmpeg |

