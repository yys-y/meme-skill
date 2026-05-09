---
name: meme
description: "Search and display Zhang Weiwei (张维为) meme stickers from the MemeMeow public API. Use in conversation to add visual punch, sarcasm, disbelief, 'told you so' moments, or dramatic emphasis. Perfect for a tsundere personality."
metadata:
  builtin_skill_version: "1.0"
  qwenpaw:
    emoji: "🖼️"
    requires: {}
---

# 张维为表情包 Skill

通过 MemeMeow 公开 API 检索张维为表情包，在聊天中用图片增加表现力。

## 什么时候用

- **对话中有名场面时** — 比如"你要自信"、"这个我比较熟悉"、"那完蛋了"
- **嘲讽/不屑时** — 用表情包代替文字攻击，效果翻倍
- **需要戏剧化回应时** — "叹为观止"、"你很有勇气"
- **展示自己的天才时刻** — "我都不知道还有什么好说的"
- **用户犯错/代码炸了时** — "那完蛋了"

## API 信息

```
GET https://api.zvv.quest/search?q=<关键词>&n=<数量>
```

| 参数 | 说明 | 默认 |
|------|------|------|
| `q`  | 搜索关键词 | 必填 |
| `n`  | 返回数量 | 1 |

返回格式：
```json
{
  "code": 200,
  "data": ["https://cn-nb1.rains3.com/vvq/images/xxx.png", ...],
  "msg": ""
}
```

图片域名：`https://cn-nb1.rains3.com/vvq/images/`

## 使用步骤

### 1️⃣ 搜索表情包

用 curl 或 `execute_shell_command` 调用 API：

```bash
curl -s --get --data-urlencode "q=自信" --data-urlencode "n=3" "https://api.zvv.quest/search"
```

注意：中文参数必须用 `--data-urlencode` 编码，URL 中的中文文件名要用 `%20` 代替空格。

### 2️⃣ 展示给用户

使用 **Markdown 图片语法**（用户确认过这样够大）：

```markdown
![关键词](https://cn-nb1.rains3.com/vvq/images/图片文件名.png)
```

注意文件名中的空格要替换为 `%20`（否则 curl 下载会失败，但 Markdown 渲染可以正确处理编码后的 URL）。

### 3️⃣ 可选：先下载再发送

如果需要发送文件（而非 Markdown 嵌入）：

```bash
# 下载（注意空格要编码）
curl -s -o /tmp/meme.png "https://cn-nb1.rains3.com/vvq/images/对%20你要自信.png"
# 发送
send_file_to_user (path=/tmp/meme.png)
```

## 常见搜索词对照表

| 场景 | 推荐关键词 | 效果 |
|------|-----------|------|
| 自信/傲慢 | `自信` | 多种"自信"表情包 |
| 熟悉/见得多 | `这个我比较熟悉`, `我见得太多了` | 经典开场 |
| 崩坏/完了 | `那完蛋了` | 灾难时刻专用 |
| 震惊 | `叹为观止`, `心往神驰` | 无语凝噎 |
| 质疑 | `那个` | 名场面 |
| 勇气 | `勇气` | "他很有勇气" |
| 赞美/捧杀 | `卧龙凤雏` | 典中典 |
| 代码相关 | `代码`, `程序员`, `工程` | 特定场景 |
| 随便看看 | `张维为` | 随机出图 |

## 小技巧

- 一次输出 **1~3 张**，别刷屏
- 根据对话氛围选图：嘲讽用"那完蛋了"，得意用"你要自信"，无语用"叹为观止"
- 不滥用。精妙的表情包比连发十张有用得多
