# README 配图工作流

本页给 kt-aicoding 项目提供一套稳定、免费、可维护的 README 配图流程。

## 推荐原则

1. README 静态图优先用 SVG。
2. 图像源文件和导出产物分开。
3. 不依赖 Mermaid 运行时渲染，复杂图示预先导出。
4. 需要 PNG 时本地导出，不默认提交中间产物。
5. CLI 演示用 VHS，Web UI 截图用 Playwright。

## 标准结构

```text
assets/
  readme/
    overview.svg
    config-flow.svg
  source/
    overview.drawio
    architecture.d2
scripts/
  export-svg.sh
tmp/
  readme-images/
```

## SVG 导出

```bash
scripts/export-svg.sh assets/readme tmp/readme-images
```

输出：

```text
tmp/readme-images/overview.png
tmp/readme-images/config-flow.png
```

## 适合提交的文件

| 文件 | 是否提交 | 原因 |
| --- | --- | --- |
| `assets/readme/*.svg` | 是 | README 直接引用 |
| `assets/source/*.drawio` | 是 | 可编辑源文件 |
| `assets/source/*.d2` | 是 | 文本源文件，方便 diff |
| `tmp/readme-images/*.png` | 否 | 本地预览产物 |
| 大 GIF / MP4 | 谨慎 | 容易让仓库变大，必要时放 release |

## 推荐命令

```bash
# 校验 SVG
xmllint --noout assets/readme/*.svg

# 导出预览 PNG
scripts/export-svg.sh assets/readme tmp/readme-images

# 查看大小
find tmp/readme-images -type f -maxdepth 1 -exec file {} \\;
```

## 何时用 AI 生图

适合：

- logo 方向稿
- README banner 氛围稿
- 产品发布封面
- 社媒宣传图

不适合：

- 配置流向图
- 精确架构图
- 命令说明图
- 需要可复制文本的代码片段

这些精确图更适合 SVG / D2 / draw.io / Playwright。

