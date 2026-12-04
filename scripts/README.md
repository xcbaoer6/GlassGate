# scripts/

安装 / 卸载 / 构建脚本。

- `install.sh` —— 纯本地安装 GlassGate 自有全套（本仓 gtk/、shell/、icons/、cursors/、wallpapers/），不联网、不 clone 任何上游；用法 `bash scripts/install.sh [light|dark]`。
- `uninstall.sh` —— 一行卸载并复位设置：`bash scripts/uninstall.sh`。
- `build-cursors.py` —— 由 `cursors/src/` 源图构建 Xcursor 光标。

脚本必须可逆：装得上、卸得净。
