#!/bin/bash
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"

git add -A -- briefings index.md
if git diff --cached --quiet; then
  echo "无新内容，跳过提交"
  exit 0
fi

git commit -q -m "brief: $(date '+%Y-%m-%d %H:%M')"
git push -q origin HEAD
echo "已推送到 GitHub 私有仓库"
