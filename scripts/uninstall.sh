#!/usr/bin/env bash
# GlassGate uninstall.sh —— 卸载 GlassGate 全套并复位设置
# 删除 ~/.local/share/{themes,icons}/GlassGate 与壁纸文件，
# gsettings 复位到 GNOME 默认（Adwaita）。不删除仓库本体。
set -u

echo "==> 删除主题/图标目录"
rm -rf "$HOME/.local/share/themes/GlassGate" "$HOME/.local/share/icons/GlassGate"
rm -f "$HOME/.local/share/backgrounds/glassgate-dark.png" "$HOME/.local/share/backgrounds/glassgate-light.png"

echo "==> 复位 gsettings"
if command -v gsettings >/dev/null 2>&1; then
  gsettings reset org.gnome.desktop.interface gtk-theme
  gsettings reset org.gnome.desktop.interface icon-theme
  gsettings reset org.gnome.desktop.interface cursor-theme
  gsettings reset org.gnome.desktop.interface cursor-size
  gsettings reset org.gnome.desktop.interface color-scheme
  gsettings reset org.gnome.desktop.interface font-name
  gsettings reset org.gnome.desktop.interface document-font-name
  gsettings reset org.gnome.desktop.wm.preferences button-layout
  gsettings reset org.gnome.desktop.background picture-uri
  gsettings reset org.gnome.desktop.background picture-uri-dark
  gsettings set org.gnome.shell.extensions.user-theme name '' 2>/dev/null || true
  # 写回安装前的收藏夹 / show-apps-at-top（install.sh 装前备份在用户本地状态目录）
  BACKUP_FILE="$HOME/.local/state/glassgate/preinstall-backup.conf"
  GG_FAVORITES="['org.gnome.Nautilus.desktop', 'firefox.desktop', 'org.gnome.Terminal.desktop', 'org.gnome.TextEditor.desktop', 'org.gnome.Calculator.desktop', 'org.gnome.Settings.desktop', 'org.gnome.Software.desktop']"
  if [ -f "$BACKUP_FILE" ]; then
    saved_favorites="$(grep '^favorite-apps=' "$BACKUP_FILE" | head -n 1 | cut -d= -f2-)"
    if [ -n "$saved_favorites" ]; then
      gsettings set org.gnome.shell favorite-apps "$saved_favorites" 2>/dev/null || gsettings reset org.gnome.shell favorite-apps
    fi
    if grep -q '^show-apps-at-top=' "$BACKUP_FILE"; then
      saved_sat="$(grep '^show-apps-at-top=' "$BACKUP_FILE" | head -n 1 | cut -d= -f2-)"
      if [ -n "$saved_sat" ] && gsettings list-schemas 2>/dev/null | grep -qx "org.gnome.shell.extensions.dash-to-dock"; then
        gsettings set org.gnome.shell.extensions.dash-to-dock show-apps-at-top "$saved_sat" 2>/dev/null || true
      fi
    fi
    rm -f "$BACKUP_FILE"
    echo "    已按安装前备份写回收藏夹与 Dock 设置"
  else
    # 无备份：只有当前值仍是 GlassGate 写的那套时才复位，不碰用户自定义
    cur_favorites="$(gsettings get org.gnome.shell favorite-apps 2>/dev/null || echo '')"
    if [ "$cur_favorites" = "$GG_FAVORITES" ]; then
      gsettings reset org.gnome.shell favorite-apps
    fi
  fi
else
  echo "!! 未找到 gsettings，仅删除了文件，请手动复位外观设置" >&2
fi

echo "卸载完成。请注销并重新登录一次，使复位完全生效。"
