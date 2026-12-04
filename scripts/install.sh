#!/usr/bin/env bash
# ============================================================
# GlassGate scripts/install.sh —— 当前为【垫底版】
# 装的是上游 MacTahoe 主题/图标 + WhiteSur 光标（均为垫底，见 NOTICE），
# 待 GlassGate 自有资产（gtk/ shell/ icons/ cursors/ wallpapers/）落地后，
# 本脚本将改为安装自有资产，旧版同轮删除（禁止新旧共存，见 AGENTS.md）。
# 本文件主体源自 ~/workspace/macos-gnome-skin/install.sh（2026-12-04 东京机真机验过）。
# ============================================================
# macOS 皮肤 for GNOME —— 一键安装（MacTahoe 新款 Tahoe 风，纯外观，不改系统功能）
# 适用：Fedora Workstation 42/43（首选）、Ubuntu 24.04/25.10（GNOME 桌面）
# 用法：bash install.sh 装浅色版
# bash install.sh dark 装深色版
# 生效：装完注销、重新登录一次
set -u

VARIANT="${1:-light}"
if [ "$VARIANT" = "dark"]; then THEME="WhiteSur-Dark"; else THEME="WhiteSur-Light"; fi
WORK="$(mktemp -d)"
echo "==> 临时目录 $WORK ，皮肤版本：$THEME"

# ---------- 1. 依赖 ----------
echo "==> [1/6] 安装依赖"
if command -v dnf >/dev/null 2>&1; then
sudo dnf install -y git sassc glib2-devel libxml2 gnome-tweaks \
gnome-shell-extension-user-theme gnome-shell-extension-dash-to-dock \
gnome-shell-extension-blur-my-shell rsms-inter-fonts || true
elif command -v apt >/dev/null 2>&1; then
sudo apt update
sudo apt install -y git sassc libglib2.0-dev-bin libxml2-utils gnome-tweaks \
gnome-shell-extensions gnome-shell-extension-manager fonts-inter || true
echo " Ubuntu 自带的 Ubuntu Dock 就是 Dash to Dock 的分支，下面的 Dock 设置对它同样生效，不用另装。"
else
echo "!! 只支持 dnf / apt 系发行版" >&2; exit 1
fi

# ---------- 2. WhiteSur 主题（GTK + Shell） ----------
echo "==> [2/6] 安装 MacTahoe 主题"
git clone --depth=1 https://github.com/vinceliuice/MacTahoe-gtk-theme.git "$WORK/gtk" || exit 1
( cd "$WORK/gtk" &&./install.sh -c Light Dark >/dev/null) || exit 1

# ---------- 3. 图标 + 光标 ----------
echo "==> [3/6] 安装 MacTahoe 图标与 WhiteSur 光标"
git clone --depth=1 https://github.com/vinceliuice/MacTahoe-icon-theme.git "$WORK/icons" || exit 1
( cd "$WORK/icons" &&./install.sh >/dev/null) || true
git clone --depth=1 https://github.com/vinceliuice/WhiteSur-cursors.git "$WORK/cursors" || exit 1
( cd "$WORK/cursors" && sudo./install.sh >/dev/null) || true

# ---------- 4. 启用扩展 ----------
echo "==> [4/6] 启用扩展（用户主题 / Dock / 毛玻璃）"
EXTS=()
for u in user-theme@gnome-shell-extensions.gcampax.github.com \
dash-to-dock@micxgx.gmail.com \
ubuntu-dock@ubuntu.com \
blur-my-shell@aunetx; do
if gnome-extensions list 2>/dev/null | grep -qx "$u"; then
gnome-extensions enable "$u" 2>/dev/null && EXTS+=("$u")
fi
done
echo " 已启用：${EXTS[*]:-无（重登后用扩展管理器手动开）}"

# ---------- 5. 外观设置 ----------
echo "==> [5/6] 应用外观设置"
gsettings set org.gnome.desktop.interface gtk-theme "$THEME"
gsettings set org.gnome.desktop.interface icon-theme 'MacTahoe'
gsettings set org.gnome.desktop.interface cursor-theme 'WhiteSur-cursors'
gsettings set org.gnome.desktop.interface font-name 'Inter 11'
gsettings set org.gnome.desktop.interface document-font-name 'Inter 11'
# 窗口按钮挪到左边（macOS 式：关闭/最小化/最大化在左上角）
gsettings set org.gnome.desktop.wm.preferences button-layout 'close,minimize,maximize:'
# Shell 主题走 WhiteSur
gsettings set org.gnome.shell.extensions.user-theme name "$THEME" 2>/dev/null || true
# Dock：底部、居中、不拉满、自动隐藏
gsettings set org.gnome.shell.extensions.dash-to-dock dock-position 'BOTTOM'
gsettings set org.gnome.shell.extensions.dash-to-dock extend-height false
gsettings set org.gnome.shell.extensions.dash-to-dock dock-fixed false
gsettings set org.gnome.shell.extensions.dash-to-dock autohide true
gsettings set org.gnome.shell.extensions.dash-to-dock intellihide true
gsettings set org.gnome.shell.extensions.dash-to-dock dash-max-icon-size 48
gsettings set org.gnome.shell.extensions.dash-to-dock show-trash false
# 壁纸：WhiteSur 自带的 macOS 风壁纸（找到就设）
WP="$(ls /usr/share/backgrounds/MacTahoe/*.jpg /usr/share/backgrounds/WhiteSur/*.jpg 2>/dev/null | head -1 || true)"
if [ -n "${WP:-}"]; then
gsettings set org.gnome.desktop.background picture-uri "file://$WP"
gsettings set org.gnome.desktop.background picture-uri-dark "file://$WP"
fi

# ---------- 6. 收尾 ----------
echo "==> [6/6] 完成"
rm -rf "$WORK"
cat <<'EOF'

装好了！请一次，全部生效。

想再像一点（可选）：
- 字体换 Apple 官方 SF Pro：developer.apple.com/fonts 下载后装到 ~/.local/share/fonts
- 微调入口：「优化（GNOME Tweaks）」和「扩展管理器」

一键还原：
gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita'
gsettings set org.gnome.desktop.interface icon-theme 'Adwaita'
gsettings set org.gnome.desktop.wm.preferences button-layout ':minimize,maximize,close'
EOF
