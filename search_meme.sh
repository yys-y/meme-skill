#!/usr/bin/env bash
# search_meme.sh — 张维为表情包检索工具
# Usage: ./search_meme.sh <关键词> [数量]
# Example: ./search_meme.sh 自信 3

set -euo pipefail

KEYWORD="${1:?请提供关键词}"
COUNT="${2:-3}"

API_URL="https://api.zvv.quest/search"

echo "🔍 搜索: $KEYWORD (最多 $COUNT 张)" >&2
RESULT=$(curl -s --get --data-urlencode "q=$KEYWORD" --data-urlencode "n=$COUNT" "$API_URL")

if echo "$RESULT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(json.dumps(d, ensure_ascii=False, indent=2))" 2>/dev/null; then
    echo "" >&2
    echo "💡 Markdown 引用: " >&2
    echo "$RESULT" | python3 -c "
import sys, json, urllib.parse
d = json.load(sys.stdin)
if d.get('code') == 200 and d.get('data'):
    for url in d['data']:
        filename = url.rsplit('/', 1)[-1]
        # URL-encode for markdown
        encoded = urllib.parse.quote(filename, safe='')
        base = url.rsplit('/', 1)[0]
        print(f'![{filename}]({base}/{encoded})')
else:
    print('没有找到匹配的表情包')
" 2>/dev/null
else
    echo "❌ API 请求失败: $RESULT" >&2
    exit 1
fi
