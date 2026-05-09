# 🖼️ QwenPaw Meme Skill — 张维为表情包

> 为你的 QwenPaw Agent 注入灵魂表情包！341 张本地图片，零 API 依赖，嘲讽、自信、震惊、无语，一应俱全。

## ✨ 功能

- **341 张本地图片** — 已全部下载到 `images/` 目录，**不依赖外部 API**
- **语境配图** — Agent 会根据对话氛围自动选择合适表情包
- **本地优先搜索** — `search_meme.sh` 先搜本地，搜不到再走 API
- **丰富词库** — 涵盖张维为经典名场面：自信、崩坏、震惊、嘲讽、国际、专业...
- **零配置** — 安装即用，无需 API Key

## 📦 安装

```bash
# 复制到 Agent 的 skills 目录下
cp -r meme-skill /path/to/workspace/skills/meme
```

## 🔧 使用方法

### 手动搜索

```bash
cd skills/meme
./search_meme.sh 自信 3
```

搜索本地图片目录，输出 Markdown 引用语法。

### 完整图鉴

查看 `MEME_CATALOG.md` 浏览全部 341 张表情包的分类列表。

## 📁 目录结构

```
meme-skill/
├── README.md           # 本文件
├── LICENSE             # MIT 许可证
├── SKILL.md            # Agent 技能说明
├── MEME_CATALOG.md     # 完整图鉴（341张分类索引）
├── search_meme.sh      # 本地优先搜索脚本
└── images/             # 341 张已下载的表情包图片
    ├── 你要自信.png
    ├── 那完蛋了.png
    ├── 他很有勇气.png
    └── ...
```

## 📊 数据来源

- 本地图片来自 [MemeMeow](https://github.com/MemeMeow-Studio/MemeMeow) 开源项目
- 341 张图片已于 2026-05-09 批量下载到本地
- API fallback: `https://api.zvv.quest/search`

## 📄 许可证

MIT
