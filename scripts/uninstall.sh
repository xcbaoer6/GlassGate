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
else
  echo "!! 未找到 gsettings，仅删除了文件，请手动复位外观设置" >&2
fi

echo "卸载完成。请注销并重新登录一次，使复位完全生效。"
