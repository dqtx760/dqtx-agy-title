#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN_SRC="$SCRIPT_DIR/plugin"
PLUGIN_DEST="$HOME/.gemini/config/plugins/dqtx-agy-title"

UNINSTALL=0
SKIP_DOCTOR=0

for arg in "$@"; do
  case "$arg" in
    --uninstall) UNINSTALL=1 ;;
    --skip-doctor) SKIP_DOCTOR=1 ;;
    -h|--help)
      echo "用法: ./install.sh [--uninstall] [--skip-doctor]"
      exit 0
      ;;
    *)
      echo "未知参数: $arg" >&2
      exit 1
      ;;
  esac
done

if [ "$UNINSTALL" -eq 1 ]; then
  if [ -d "$PLUGIN_DEST" ]; then
    rm -rf "$PLUGIN_DEST"
    echo "已卸载 dqtx-agy-title：$PLUGIN_DEST"
  else
    echo "未找到已安装的 dqtx-agy-title：$PLUGIN_DEST"
  fi
  exit 0
fi

if [ ! -f "$PLUGIN_SRC/plugin.json" ]; then
  echo "未在 $PLUGIN_SRC 找到 plugin.json" >&2
  exit 1
fi

mkdir -p "$(dirname "$PLUGIN_DEST")"
rm -rf "$PLUGIN_DEST"
cp -R "$PLUGIN_SRC" "$PLUGIN_DEST"

cat > "$PLUGIN_DEST/hooks.json" <<'EOF'
{
  "dqtx-agy-title": {
    "Stop": [
      {
        "type": "command",
        "command": "for p in /opt/homebrew/bin/python3 /usr/local/bin/python3 python3; do command -v \"$p\" >/dev/null 2>&1 && exec \"$p\" ./scripts/oil_agy_title.py hook; done",
        "timeout": 10
      }
    ]
  }
}
EOF

echo "已安装 dqtx-agy-title 到：$PLUGIN_DEST"

if [ "$SKIP_DOCTOR" -eq 0 ]; then
  PY_BIN=""
  for p in /opt/homebrew/bin/python3 /usr/local/bin/python3 python3; do
    if command -v "$p" >/dev/null 2>&1; then
      PY_BIN="$p"
      break
    fi
  done
  if [ -n "$PY_BIN" ]; then
    echo ""
    echo "正在运行 doctor 检查..."
    "$PY_BIN" "$PLUGIN_DEST/skills/dqtx-agy-title/scripts/run.py" doctor || echo "警告：doctor 检查未完全通过，请确认已安装并登录 agy CLI。"
  else
    echo "警告：未找到 python3，请先安装 Python 3.9+。" >&2
  fi
fi

echo ""
echo "完成！新开一个 Antigravity 会话即可生效；也可在 Customizations -> Installed 中管理 dqtx-agy-title。"
