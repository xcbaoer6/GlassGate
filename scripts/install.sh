#!/usr/bin/env bash
# ============================================================
# GlassGate install.sh —— 安装 GlassGate 自有全套（主题/图标/光标/壁纸）
# 纯本地安装：不联网、不 clone 任何上游。资产全部来自本仓：
#   gtk/GlassGate（GTK3/GTK4 + index.theme）、shell/GlassGate（GNOME Shell）、
#   icons/GlassGate（freedesktop 图标主题）、cursors/GlassGate（Xcursor）、
#   wallpapers/（自绘壁纸）。
# 用法：bash scripts/install.sh [light|dark]   （默认 light）
# 幂等：重复执行不报错；单步失败只提示，最后汇总。
# 卸载：bash scripts/uninstall.sh
# ============================================================
set -u

VARIANT="${1:-light}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
FAILURES=()

step() { echo "==> $*"; }
warn() { echo "!! $*" >&2; FAILURES+=("$*"); }

THEME_DIR="$HOME/.local/share/themes/GlassGate"
ICON_DIR="$HOME/.local/share/icons/GlassGate"
BG_DIR="$HOME/.local/share/backgrounds"
# 安装前设置备份（仅存用户本地状态目录，绝不进仓）：卸载时据此写回。
STATE_DIR="$HOME/.local/state/glassgate"
BACKUP_FILE="$STATE_DIR/preinstall-backup.conf"

# 写备份：只在备份不存在时写——重复安装不许覆盖掉真正的原始值（幂等）。
backup_once() {
  # $1=key  $2=value
  [ -f "$BACKUP_FILE" ] && grep -q "^$1=" "$BACKUP_FILE" && return 0
  mkdir -p "$STATE_DIR" || return 1
  printf '%s=%s\n' "$1" "$2" >> "$BACKUP_FILE"
}

# ---------- 1. 主题（GTK + Shell 合并目录） ----------
step "[1/5] 安装主题到 $THEME_DIR"
mkdir -p "$THEME_DIR" || warn "无法创建 $THEME_DIR"
cp "$ROOT/gtk/GlassGate/index.theme" "$THEME_DIR/" || warn "index.theme 复制失败"
rm -rf "$THEME_DIR/gtk-3.0" "$THEME_DIR/gtk-4.0" "$THEME_DIR/gnome-shell"
cp -r "$ROOT/gtk/GlassGate/gtk-3.0" "$THEME_DIR/" || warn "gtk-3.0 复制失败"
cp -r "$ROOT/gtk/GlassGate/gtk-4.0" "$THEME_DIR/" || warn "gtk-4.0 复制失败"
cp -r "$ROOT/shell/GlassGate/gnome-shell" "$THEME_DIR/" || warn "gnome-shell 复制失败"

# ---------- 2. 图标 + 光标（合并为一个图标主题目录） ----------
step "[2/5] 安装图标与光标到 $ICON_DIR"
rm -rf "$ICON_DIR"
mkdir -p "$(dirname "$ICON_DIR")" || warn "无法创建图标目录"
cp -r "$ROOT/icons/GlassGate" "$ICON_DIR" || warn "图标复制失败"
cp -r "$ROOT/cursors/GlassGate/cursors" "$ICON_DIR/cursors" || warn "光标文件合并失败"
cp "$ROOT/cursors/GlassGate/cursor.theme" "$ICON_DIR/" || warn "cursor.theme 合并失败"
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
  gtk-update-icon-cache -f "$ICON_DIR" >/dev/null 2>&1 || warn "图标缓存刷新失败（不影响使用，登录后自动生成）"
fi

# ---------- 3. 壁纸 ----------
step "[3/5] 安装壁纸到 $BG_DIR"
mkdir -p "$BG_DIR" || warn "无法创建 $BG_DIR"
cp "$ROOT/wallpapers/glassgate-dark.png" "$ROOT/wallpapers/glassgate-light.png" "$BG_DIR/" || warn "壁纸复制失败"
if [ "$VARIANT" = "dark" ]; then WP="glassgate-dark.png"; else WP="glassgate-light.png"; fi

# ---------- 4. gsettings ----------
step "[4/5] 应用设置（gsettings）"
if command -v gsettings >/dev/null 2>&1; then
  gsettings set org.gnome.desktop.interface gtk-theme 'GlassGate' || warn "gtk-theme 设置失败"
  gsettings set org.gnome.desktop.interface icon-theme 'GlassGate' || warn "icon-theme 设置失败"
  gsettings set org.gnome.desktop.interface cursor-theme 'GlassGate' || warn "cursor-theme 设置失败"
  gsettings set org.gnome.desktop.interface cursor-size 24 || warn "cursor-size 设置失败"
  if [ "$VARIANT" = "dark" ]; then
    gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark' || warn "color-scheme 设置失败"
  else
    gsettings set org.gnome.desktop.interface color-scheme 'prefer-light' || warn "color-scheme 设置失败"
  fi
  # 窗口按钮挪到左边（macOS 式：关闭/最小化/最大化在左上角）
  gsettings set org.gnome.desktop.wm.preferences button-layout 'close,minimize,maximize:' || warn "button-layout 设置失败"
  # 壁纸：浅/深都指向所选变体，保持一致
  gsettings set org.gnome.desktop.background picture-uri "file://$BG_DIR/$WP" || warn "壁纸设置失败"
  gsettings set org.gnome.desktop.background picture-uri-dark "file://$BG_DIR/$WP" || warn "壁纸（深色）设置失败"
  # 字体：系统装有 Inter 才设置，不强装
  if fc-list 2>/dev/null | grep -qi "Inter"; then
    gsettings set org.gnome.desktop.interface font-name 'Inter 11' || warn "字体设置失败"
    gsettings set org.gnome.desktop.interface document-font-name 'Inter 11' || warn "文档字体设置失败"
  else
    echo "    未检测到 Inter 字体，跳过字体设置（可自行安装 Inter 后重跑）"
  fi
  # Shell 主题：User Themes 扩展检测以磁盘实查为主——东京机实测
  # `gnome-extensions list` 输出为空、误判未装，导致 Shell 主题被跳过。
  # 两个标准安装路径任一存在即视为可用；命令行只作兜底。
  USER_THEME_ID="user-theme@gnome-shell-extensions.gcampax.github.com"
  user_theme_found=""
  if [ -d "$HOME/.local/share/gnome-shell/extensions/$USER_THEME_ID" ] \
     || [ -d "/usr/share/gnome-shell/extensions/$USER_THEME_ID" ]; then
    user_theme_found="disk"
  elif command -v gnome-extensions >/dev/null 2>&1 \
     && gnome-extensions list 2>/dev/null | grep -qx "$USER_THEME_ID"; then
    user_theme_found="cli"
  fi
  if [ -n "$user_theme_found" ]; then
    gnome-extensions enable "$USER_THEME_ID" 2>/dev/null || true
    gsettings set org.gnome.shell.extensions.user-theme name 'GlassGate' || warn "Shell 主题设置失败"
  else
    warn "未检测到 User Themes 扩展：Shell 主题未启用（顶栏/Dock/弹窗样式不会生效）——装上扩展后重跑本脚本即可"
  fi
  # 默认收藏夹（Dock 构成）：macOS 式核心集——文件第一、其余按高频序。
  # 只在当前值为空、仍是发行版默认、或已是本脚本写过的值时才写；
  # 用户已自定义则跳过并说明。原值先备份，卸载时写回。
  GG_FAVORITES="['org.gnome.Nautilus.desktop', 'firefox.desktop', 'org.gnome.Terminal.desktop', 'org.gnome.TextEditor.desktop', 'org.gnome.Calculator.desktop', 'org.gnome.Settings.desktop', 'org.gnome.Software.desktop']"
  cur_favorites="$(gsettings get org.gnome.shell favorite-apps 2>/dev/null || echo '')"
  backup_once "favorite-apps" "$cur_favorites" || warn "收藏夹原值备份失败"
  favorites_is_default=0
  case "$cur_favorites" in
    ""|"@as []"|"[]") favorites_is_default=1 ;;
  esac
  # 已知发行版默认（GNOME 上游 / Ubuntu 24.04 / Fedora 40 一带口径，命中即视为未自定义）
  for known_default in \
    "['org.gnome.Nautilus.desktop', 'org.gnome.Software.desktop']" \
    "['firefox.desktop', 'org.gnome.Thunderbird.desktop', 'org.gnome.Nautilus.desktop', 'org.gnome.Rhythmbox3.desktop', 'org.gnome.LibreOffice.Writer.desktop', 'org.gnome.Software.desktop', 'org.gnome.Yelp.desktop']" \
    "['firefox.desktop', 'org.mozilla.Thunderbird.desktop', 'org.gnome.Nautilus.desktop', 'org.gnome.Rhythmbox3.desktop', 'org.gnome.LibreOffice.Writer.desktop', 'org.gnome.Software.desktop', 'org.gnome.Yelp.desktop', 'org.gnome.Trash.desktop']" \
    ; do
    [ "$cur_favorites" = "$known_default" ] && favorites_is_default=1
  done
  if [ "$cur_favorites" = "$GG_FAVORITES" ]; then
    echo "    Dock 收藏夹已是 GlassGate 默认集，跳过（幂等）"
  elif [ "$favorites_is_default" -eq 1 ]; then
    gsettings set org.gnome.shell favorite-apps "$GG_FAVORITES" || warn "Dock 收藏夹设置失败"
  else
    echo "    Dock 收藏夹已被用户自定义，跳过不覆盖（当前值：$cur_favorites）"
  fi
  # Dock：底部、居中、不拉满、自动隐藏（dash-to-dock 与 Ubuntu Dock 同 schema）
  for schema in org.gnome.shell.extensions.dash-to-dock; do
    if gsettings list-schemas 2>/dev/null | grep -qx "$schema"; then
      gsettings set $schema dock-position 'BOTTOM' || true
      gsettings set $schema extend-height false || true
      gsettings set $schema dock-fixed false || true
      gsettings set $schema autohide true || true
      gsettings set $schema intellihide true || true
      gsettings set $schema dash-max-icon-size 40 || true
      gsettings set $schema show-trash false || true
      # 「显示应用」钮到 Dock 首位附近（对应 macOS 构成里 Apps 第二的顺序感）
      if gsettings list-keys $schema 2>/dev/null | grep -qx "show-apps-at-top"; then
        cur_sat="$(gsettings get $schema show-apps-at-top 2>/dev/null || echo '')"
        backup_once "show-apps-at-top" "$cur_sat" || true
        gsettings set $schema show-apps-at-top true || true
      fi
    fi
  done
else
  warn "未找到 gsettings，跳过设置应用（文件已装好，可手动选用 GlassGate）"
fi

# ---------- 5. 汇总 ----------
step "[5/5] 完成"
if [ "${#FAILURES[@]}" -gt 0 ]; then
  echo "以下步骤有问题（其余已装好）："
  printf '  - %s\n' "${FAILURES[@]}"
else
  echo "GlassGate 全套安装完成。"
fi
echo "请注销并重新登录一次，使 Shell 主题与光标完全生效。"
echo "卸载：bash scripts/uninstall.sh"
