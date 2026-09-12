#!/usr/bin/env bash
# ship.sh — 一键提交推送 + (可选) 同步 vault
# Usage:
#   bash ship.sh "改动描述"                  # 仅提交推送
#   VAULT_DIR=/path/to/vault bash ship.sh "改动描述"   # 推送后同步到指定 vault
#
# NOTE: 本仓库为公开仓库。不要在本脚本中硬编码个人路径；
#       vault 目录通过 VAULT_DIR 环境变量传入。

set -euo pipefail

MSG="${1:-update}"
SKILL_NAME="synthon"
REPO="coeus-io/$SKILL_NAME"

echo ">>> 1/3 提交推送..."
cd "$(dirname "$0")"
git add -A
git commit -m "$MSG" || echo "(nothing to commit, continuing)"
git push origin master

if [ -n "${VAULT_DIR:-}" ]; then
  echo ">>> 2/3 同步 vault: $VAULT_DIR ..."
  cd "$VAULT_DIR"
  npx skills install "github:$REPO"
else
  echo ">>> 2/3 跳过 vault 同步 (未设置 VAULT_DIR)"
fi

echo ">>> 3/3 完成!"
git -C "$(dirname "$0")" log --oneline -3
