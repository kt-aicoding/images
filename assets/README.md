# 资产目录

`assets/` 存放需要进入版本管理的图像或图示。临时预览、批量导出和本地试验产物应放在已忽略的 `tmp/` 中。

建议结构：

```text
assets/
  readme/     # README 直接引用的 SVG、PNG 或 WebP
  source/     # draw.io、D2、Excalidraw 等可编辑源文件
  examples/   # 可复用的示例资产
```

当前示例：

- [`examples/readme-assets-workflow.svg`](./examples/readme-assets-workflow.svg)：README 配图工作流示意图。

提交 AI 生成资产时，在同级文档中记录模型、prompt、seed、日期和许可信息。
