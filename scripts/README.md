# scripts/

安装 / 卸载 / 构建脚本。

- `install.sh` —— 纯本地安装 GlassGate 自有全套（本仓 gtk/、shell/、icons/、cursors/、wallpapers/），不联网、不 clone 任何上游；用法 `bash scripts/install.sh [light|dark]`。附带两件设置：①Dock 默认收藏夹——当前值为空或仍是发行版默认时，写入 macOS 式核心集（文件 / Firefox / 终端 / 文本编辑 / 计算器 / 设置 / 软件），并把 dash-to-dock 的 `show-apps-at-top` 设为 true；用户已自定义收藏夹则跳过不覆盖；②User Themes 扩展以磁盘实查为准（`~/.local/share/gnome-shell/extensions/` 或 `/usr/share/gnome-shell/extensions/` 下存在即启用），检测不到时明确警告「Shell 主题未启用」，不静默跳过。改设置前先把原值备份到 `~/.local/state/glassgate/preinstall-backup.conf`（用户本地状态文件，不进仓，重复安装不覆盖原备份）。
- `uninstall.sh` —— 一行卸载并复位设置：`bash scripts/uninstall.sh`。收藏夹与 `show-apps-at-top` 按上述备份写回安装前的值，无备份时只在当前值仍是 GlassGate 默认集时才复位。
- `build-cursors.py` —— 由 `cursors/src/` 源图构建 Xcursor 光标。

脚本必须可逆：装得上、卸得净。
