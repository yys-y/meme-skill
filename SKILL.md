---
name: meme
description: "Search and display Zhang Weiwei (张维为) meme stickers. 341 pre-downloaded local images + MemeMeow public API fallback. Perfect for adding visual punch, sarcasm, disbelief, or dramatic emphasis in conversation."
metadata:
  builtin_skill_version: "2.0"
  qwenpaw:
    emoji: "🖼️"
    requires: {}
---

# 张维为表情包 Skill v2.0

341 张表情包已下载到 **`images/`** 目录。搜索时 **本地优先**，找不到再走 API。

## 检索方式

### 方式一：本地搜索（推荐）

直接用 `search_meme.sh`，自动走本地优先：

```bash
cd /app/data/meme-skill
./search_meme.sh 自信 3
```

特点：
- 搜索 `images/` 下的 `.png` 文件，模糊匹配文件名（大小写不敏感）
- 本地结果不够时自动 fallback 到 API
- 输出 Markdown 图片语法

### 方式二：直接按文件名索引

所有 341 张图片在 `images/` 目录下，文件名即搜索词。例如搜"自信"的图片就是文件名含"自信"的。

### 方式三：API fallback

当本地没有匹配时，自动调用：

```
GET https://api.zvv.quest/search?q=<关键词>&n=<数量>
```

## 使用步骤

### 在对话中发图

```markdown
![描述](./images/你要自信.png)
```

注意：文件名中的中文空格用 `%20` 编码。

### 先预览再发

```bash
open images/你要自信.png
```

或直接发送文件：

```bash
send_file_to_user (path=./images/你要自信.png)
```

### 手动验证图片

⚠️ API 返回的远程图片有时已删除（404），发远程序前先检查：

```bash
STATUS=$(curl -s -o /dev/null -w "%{http_code}" "图片URL")
# 200 才展示
```

本地 `images/` 下的图已验证过，可直接用。

## 常见搜索词

| 场景 | 推荐关键词 | 本地图数 |
|------|-----------|---------|
| 自信/傲慢 | `自信`、`自豪`、`骄傲` | 12 |
| 崩坏/完了 | `完蛋`、`失败`、`挫折` | 12 |
| 震惊/无语 | `震惊`、`震撼`、`大跌眼镜` | 12 |
| 嘲讽/质疑 | `勇气`、`忽悠`、`撒谎` | 13 |
| 专业/分析 | `问题`、`简单`、`理解`、`清楚` | 26 |
| 国际/比较 | `中国`、`美国`、`西方`、`国际` | 23 |
| 学习/成长 | `学习`、`进步`、`努力` | 6 |
| 感叹/评价 | `精彩`、`优秀`、`喜欢` | 17 |
| 担忧/害怕 | `害怕`、`担心`、`心虚` | 8 |
| 确认/肯定 | `确实`、`同意` | 6 |
| 代码/工程 | `技术`、`程序`、`解决` | 5 |
| 随机 | 任意关键词 | 201+ |

## 完整图鉴

查看 `MEME_CATALOG.md` 获取所有 341 张图片的详细分类。

## 小贴士

- 一次输出 **1~3 张**，别刷屏
- 得意时用"自信"类，无语时用"震惊"类，嘲讽时用"勇气/忽悠"类
- 本地已有图优先用本地的（不依赖外部 API）
- 精妙的表情包比连发十张有用得多
