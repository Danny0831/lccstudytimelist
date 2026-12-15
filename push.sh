#!/usr/bin/env bash
# 一鍵 commit + push（Mac / Linux）
cd "$(dirname "$0")" || exit 1
echo "===== 目前修改的檔案 ====="
git status --short
read -r -p "請輸入這次修改的說明（直接按 Enter 則自動用日期）: " msg
[ -z "$msg" ] && msg="更新 $(date '+%Y-%m-%d %H:%M')"
git add -A
git commit -m "$msg"
git push
