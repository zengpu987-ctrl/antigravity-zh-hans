#!/bin/bash
# 安装 Antigravity 中文汉化补漏名单
set -euo pipefail

BIN="${ANTIGRAVITY_HANS_BIN:-$HOME/.local/bin/antigravity-hans}"
DIR="$(dirname "$BIN")"
SRC="$(cd "$(dirname "$0")" && pwd)/custom-translations.txt"
DEST="$DIR/custom-translations.txt"

if [ ! -x "$BIN" ]; then
  echo "找不到 $BIN，请先安装 Antigravity-Hans。" >&2
  exit 1
fi

if [ -f "$DEST" ]; then
  cp "$DEST" "$DEST.bak-$(date +%Y%m%d-%H%M%S)"
  echo "已备份原名单: $DEST.bak-*"
fi

cp "$SRC" "$DEST"
chmod 644 "$DEST"
echo "已写入 $DEST"

"$BIN" --stop || true
if launchctl print "gui/$(id -u)/com.antigravity.hans.daemon" >/dev/null 2>&1; then
  launchctl kickstart -k "gui/$(id -u)/com.antigravity.hans.daemon"
  echo "已重启汉化守护，名单生效。"
else
  echo "未检测到后台守护，请重新运行: $BIN --app"
fi
