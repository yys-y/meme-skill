# 🖼️ QwenPaw Meme Skill — 张维为表情包

> 为你的 QwenPaw Agent 注入灵魂表情包！对话中根据语境自动配图，嘲讽、自信、震惊、无语，一应俱全。

## ✨ 功能

- **语境配图** — Agent 会根据对话氛围自动选择合适表情包
- **丰富词库** — 涵盖张维为经典名场面：自信、熟悉、崩坏、震惊...
- **公开 API** — 基于 [MemeMeow](https://github.com/MemeMeow-Studio/MemeMeow) 开源项目，图片持续更新
- **零配置** — 安装即用，无需 API Key

## 📦 安装

### 方式一：直接复制（推荐）

```bash
# 将 meme-skill 目录复制到 Agent 的 skills 目录下
cp -r meme-skill /path/to/workspace/skills/meme

# 重启 Agent 即可生效
```

### 方式二：Git 子模块

```bash
cd /path/to/workspace
git submodule add https://github.com/你的用户名/meme-skill skills/meme
```

## 🔧 使用方法

安装后，Agent 会在以下场景**自动**调用表情包：

| 场景 | 配图 |
|------|------|
| 😏 得意/自信 | 「你要自信」「我都不知道还有什么好说的」 |
| 😂 嘲讽 | 「那完蛋了」「你很有勇气」 |
| 😑 无语 | 「叹为观止 心往神驰」 |
| 😱 震惊 | 「这个我见得太多了」「我做过尝试」 |
| 🫠 崩坏 | 「那完蛋了」「完蛋」 |
| 🤔 质疑 | 「那个」 |
| 🎲 随机 | 搜「张维为」随缘出图 |

### 手动搜索

也可以直接调搜索脚本：

```bash
bash skills/meme/search_meme.sh 自信 3
```

输出示例：

```json
{
  "code": 200,
  "data": [
    "https://cn-nb1.rains3.com/vvq/images/比较自信.png",
    "https://cn-nb1.rains3.com/vvq/images/对 你要自信.png"
  ]
}
```

## 📁 目录结构

```
meme-skill/
├── README.md          # 本文件
├── LICENSE            # MIT 许可证
├── SKILL.md           # Agent 技能说明（核心文件）
└── search_meme.sh     # 表情包搜索脚本
```

## ⚙️ 技术细节

### API

```
GET https://api.zvv.quest/search?q=<关键词>&n=<数量>
```

| 参数 | 类型 | 说明 | 默认 |
|------|------|------|------|
| `q` | string | 搜索关键词 | 必填 |
| `n` | int | 返回图片数量 | 1 |

### 图片格式

- 格式：PNG
- 典型分辨率：852×480
- 存储：阿里云 OSS（`cn-nb1.rains3.com`）

## 🤝 致谢

- 表情包数据来自 [MemeMeow](https://github.com/MemeMeow-Studio/MemeMeow) 开源项目
- 感谢原项目维护者收集整理张维为表情包

## 📄 许可证

MIT
