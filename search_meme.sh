#!/usr/bin/env bash
# search_meme.sh — 张维为表情包检索工具
# 本地优先搜索，API 作备选
# Usage: ./search_meme.sh <关键词> [数量]
# Example: ./search_meme.sh 自信 3

set -euo pipefail

KEYWORD="${1:?请提供关键词}"
COUNT="${2:-3}"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
IMAGE_DIR="$SCRIPT_DIR/images"
API_URL="https://api.zvv.quest/search"

echo "🔍 搜索: $KEYWORD (最多 $COUNT 张)" >&2

# === 1. 本地搜索 ===
LOCAL_MATCHES=()
if [ -d "$IMAGE_DIR" ]; then
    while IFS= read -r -d '' f; do
        name=$(basename "$f")
        # Fuzzy match: keyword contained in filename (case-insensitive)
        if echo "$name" | grep -qi "$KEYWORD"; then
            LOCAL_MATCHES+=("$f")
        fi
    done < <(find "$IMAGE_DIR" -maxdepth 1 -name '*.png' -print0 2>/dev/null)
fi

if [ "${#LOCAL_MATCHES[@]}" -ge 1 ]; then
    echo "📁 本地命中: ${#LOCAL_MATCHES[@]} 张" >&2
    echo "" >&2
    echo "💡 Markdown 引用: " >&2
    SHOW=$(( COUNT < ${#LOCAL_MATCHES[@]} ? COUNT : ${#LOCAL_MATCHES[@]} ))
    for ((i=0; i<SHOW; i++)); do
        fpath="${LOCAL_MATCHES[$i]}"
        name=$(basename "$fpath")
        # Build relative path for markdown
        echo "![$name](./images/$name)"
    done
fi

# === 2. 如果本地结果不够，fallback 到 API ===
NEED=$(( COUNT - ${#LOCAL_MATCHES[@]} ))
if [ "$NEED" -gt 0 ]; then
    echo "" >&2
    echo "🌐 API 补充搜索 (还需 $NEED 张)..." >&2
    RESULT=$(curl -s --get --data-urlencode "q=$KEYWORD" --data-urlencode "n=$NEED" "$API_URL" 2>/dev/null || echo '{"code":500}')
    
    echo "$RESULT" | python3 -c "
import sys, json
d = json.load(sys.stdin)
if d.get('code') == 200 and d.get('data'):
    for url in d['data']:
        filename = url.rsplit('/', 1)[-1]
        print(f'![{filename}]({url})')
" 2>/dev/null
fi

# === 3. 如果都没找到 ===
TOTAL_MATCHES=${#LOCAL_MATCHES[@]}
API_HITS=0
if [ -n "${RESULT:-}" ]; then
    API_HITS=$(echo "$RESULT" | python3 -c "import sys,json;d=json.load(sys.stdin);print(len(d.get('data',[])))" 2>/dev/null || echo "0")
fi
if [ "$TOTAL_MATCHES" -eq 0 ] && [ "$API_HITS" -eq 0 ] 2>/dev/null; then
    echo "😅 没有找到匹配的表情包" >&2
    exit 1
fi
