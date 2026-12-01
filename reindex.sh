#!/bin/bash
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
OUT_DIR="$DIR/briefings"
INDEX="$DIR/index.md"

[ -d "$OUT_DIR" ] || { echo "briefings/ 不存在，先创建文章"; exit 1; }

TOTAL=$(find "$OUT_DIR" -maxdepth 1 -name '*.md' | wc -l | tr -d ' ')
NOW=$(date '+%Y-%m-%d %H:%M')

{
  printf '# Agent 架构设计日报 · 索引\n\n'
  printf '共 %s 篇 · 最近更新 %s\n\n' "$TOTAL" "$NOW"
  if [ "$TOTAL" -gt 0 ]; then
    printf '| 日期 | 形式 | 标题 |\n|------|------|------|\n'
    for f in $(ls -t "$OUT_DIR"/*.md 2>/dev/null); do
      d=$(grep -m1 '^date: ' "$f" 2>/dev/null | sed 's/^date: *//' || true)
      fm=$(grep -m1 '^form: ' "$f" 2>/dev/null | sed 's/^form: *//' || true)
      t=$(grep -m1 '^# ' "$f" 2>/dev/null | sed 's/^# *//' | sed 's/|/\\|/g' || true)
      case "$fm" in blog) label="博文" ;; *) label="简报" ;; esac
      printf '| %s | %s | [%s](%s/%s) |\n' "$d" "$label" "$t" "briefings" "$(basename "$f")"
    done
  fi
} >"$INDEX"

echo "index.md 已重建（$TOTAL 篇）"
