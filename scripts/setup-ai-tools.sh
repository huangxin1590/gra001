#!/usr/bin/env bash
# AI 工具链一键安装：graphify + openspec + superpowers
# 跨平台：macOS / Linux / Windows (Git Bash)
# 用法：bash scripts/setup-ai-tools.sh

set -e

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CLAUDE_DIR="${HOME}/.claude"

# 检测平台
case "$(uname -s)" in
    Darwin*)    PLATFORM="macOS" ;;
    Linux*)     PLATFORM="Linux" ;;
    MINGW*|MSYS*|CYGWIN*)  PLATFORM="Windows-GitBash" ;;
    *)          PLATFORM="Unknown" ;;
esac

echo "=== AI 工具链安装 ==="
echo "平台: $PLATFORM"
echo "项目根目录: $PROJECT_ROOT"
echo ""

if [ "$PLATFORM" = "Unknown" ]; then
    echo "⚠️  无法识别平台，请确认在 macOS / Linux / Windows Git Bash 下运行"
    exit 1
fi

# ------------------------------------------------------------------
# 1. graphify (PyPI 包名 graphifyy，CLI 命令 graphify)
# ------------------------------------------------------------------
echo "[1/3] 检查 graphify..."
if command -v graphify >/dev/null 2>&1 && graphify --help >/dev/null 2>&1; then
    echo "  已安装"
else
    echo "  安装中..."
    PIP_CMD=""
    for cmd in pip3 pip; do
        if command -v $cmd >/dev/null 2>&1; then
            PIP_CMD=$cmd
            break
        fi
    done
    if [ -z "$PIP_CMD" ]; then
        echo "  错误: 未找到 pip/pip3"
        echo "  - macOS:   先装 Python 3 (推荐 pyenv 或 brew install python)"
        echo "  - Linux:   apt install python3-pip 或 yum install python3-pip"
        echo "  - Windows: 从 python.org 下载安装包，安装时勾选 Add to PATH"
        exit 1
    fi
    $PIP_CMD install graphifyy 2>/dev/null \
        || $PIP_CMD install graphifyy --break-system-packages 2>/dev/null \
        || $PIP_CMD install --user graphifyy
fi

# ------------------------------------------------------------------
# 2. openspec
# ------------------------------------------------------------------
echo "[2/3] 检查 openspec..."
if command -v openspec >/dev/null 2>&1; then
    echo "  已安装 ($(openspec --version))"
else
    echo "  安装中..."
    if ! command -v npm >/dev/null 2>&1; then
        echo "  错误: 未找到 npm，请先装 Node.js"
        echo "  - macOS:   brew install node 或从 nodejs.org"
        echo "  - Linux:   apt install nodejs npm"
        echo "  - Windows: 从 nodejs.org 下载 LTS 安装"
        exit 1
    fi
    npm install -g @fission-ai/openspec@latest
fi

# ------------------------------------------------------------------
# 3. superpowers (manual install)
# ------------------------------------------------------------------
echo "[3/3] 检查 superpowers..."
SUPERPOWERS_DIR="${CLAUDE_DIR}/manual-plugins/superpowers"
if [ -d "$SUPERPOWERS_DIR" ]; then
    echo "  已安装"
else
    echo "  安装中..."
    mkdir -p "${CLAUDE_DIR}/manual-plugins" "${CLAUDE_DIR}/skills"
    git clone --depth 1 https://github.com/obra/superpowers.git "$SUPERPOWERS_DIR"
    cp -R "$SUPERPOWERS_DIR/skills/"* "${CLAUDE_DIR}/skills/"

    SETTINGS="${CLAUDE_DIR}/settings.json"
    if [ -f "$SETTINGS" ] && ! grep -q "session-start" "$SETTINGS"; then
        echo ""
        echo "  ⚠️  请手动把以下内容加到 ${SETTINGS} 顶层（与 \"permissions\" 同级）:"
        cat <<'EOF'

  "hooks": {
    "SessionStart": [
      {
        "matcher": "startup|clear|compact",
        "hooks": [
          {
            "type": "command",
            "command": "CLAUDE_PLUGIN_ROOT=$HOME/.claude/manual-plugins/superpowers bash $HOME/.claude/manual-plugins/superpowers/hooks/session-start",
            "async": false
          }
        ]
      }
    ]
  },

EOF
    fi
fi

# ------------------------------------------------------------------
# 4. 项目内 graphify 集成（hook + CLAUDE.md）
# ------------------------------------------------------------------
cd "$PROJECT_ROOT"

if [ ! -f .git/hooks/post-commit ] || ! grep -q "graphify-hook-start" .git/hooks/post-commit 2>/dev/null; then
    echo ""
    echo "[hook] 安装 git post-commit hook..."
    graphify hook install || true
    if [ -f .git/hooks/husky.sh ] || grep -q "husky" .git/hooks/post-commit 2>/dev/null; then
        echo "  ⚠️  本项目用 husky，post-commit hook 顺序可能有问题"
        echo "      请按 AI-TOOLKIT.md 附录 C 修正：把 graphify 段移到 husky 段之前"
    fi
fi

if [ ! -f CLAUDE.md ] || ! grep -q "graphify" CLAUDE.md 2>/dev/null; then
    echo ""
    echo "[CLAUDE.md] 写入 graphify 项目指令..."
    graphify claude install || true
fi

# 让 .gitattributes 的 merge=ours 生效
git config merge.ours.driver true 2>/dev/null || true

echo ""
echo "=== 安装完成 ==="
echo ""
echo "工具版本汇总:"
echo "  graphify:    $(graphify --help 2>&1 | head -1 || echo '未知')"
echo "  openspec:    $(openspec --version 2>&1 || echo '未知')"
echo "  superpowers: $(ls $CLAUDE_DIR/skills/ 2>/dev/null | wc -l) skills 已加载"
echo ""
echo "下一步:"
echo "  1. 重启 Claude Code (让 superpowers SessionStart hook 生效)"
echo "  2. 看图谱报告: cat graphify-out/GRAPH_REPORT.md"
case "$PLATFORM" in
    macOS)            echo "  3. 看可视化:   open graphify-out/graph.html" ;;
    Linux)            echo "  3. 看可视化:   xdg-open graphify-out/graph.html" ;;
    Windows-GitBash)  echo "  3. 看可视化:   start graphify-out/graph.html" ;;
esac
echo "     (没有？跑: graphify export html)"
echo "  4. 团队协作规则: cat AI-TOOLKIT.md"