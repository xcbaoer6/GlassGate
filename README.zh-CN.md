# GlassGate

**一个开源的 GNOME 主题：资产全部自绘，视觉语言取自 macOS 27「Golden Gate」，装在你现有的 GNOME 桌面上。**

English: [README.md](README.md)

GlassGate 是一个**主题**——不是发行版，不是桌面环境。它装在你已经在用的 GNOME 桌面之上，只动外观这一层：

- `gtk/` — GTK 主题（CSS），覆盖 GTK3 与 GTK4/libadwaita 可及的范围：全系统统一收紧的窗口圆角、贴边侧边栏、更统一的工具栏
- `shell/` — GNOME Shell 主题：顶栏、悬浮玻璃 Dock、活动概览、锁屏
- `icons/` — 自绘 SVG 图标主题，严格遵循 freedesktop 图标主题规范与图标命名规范，含 symbolic 单色图标，各尺寸按光学尺寸原则单独简化：共 351 个 SVG 文件、226 个独立图稿（其余为同一图稿在 freedesktop 标准别名下的同文件复制）
- `cursors/` — 自绘光标（34 态），按 Xcursor 格式打包，热点逐个校准
- `wallpapers/` — 为本主题自绘/生成的配套壁纸

全部视觉数值（圆角、玻璃不透明度、间距、色值）收敛于一份**设计令牌**（`design/tokens.md`，含派生色登记），GTK 与 Shell 两套样式都取自令牌，CSS 里不许散写未登记的魔法数。

## 现状

**v0.1.0 —— 首个发布版。** 核心版已全量落地：GTK 与 Shell 样式、自绘图标主题、光标整套与壁纸均为 GlassGate 自有资产。设计底稿（框定书）存于项目本地工作文件、不随仓发布；项目宪法在 [`AGENTS.md`](AGENTS.md)。

## 路线图

1. **核心版先行（v0.1.0 已完成）**——Dock 高频应用图标、文件夹图标、光标整套、壁纸，以及 GTK/Shell 样式的「27 增量」调校（圆角、侧边栏、工具栏、玻璃不透明度、活动窗口区分）
2. **长尾后补**——图标覆盖按 freedesktop 命名规范逐批扩；没覆盖的应用靠图标主题继承垫底
3. **逐版验活**——每版在 Ubuntu LTS 与最新 Fedora 上，浅色+深色、100%/200% 缩放，截图过目

## 安装

```bash
bash scripts/install.sh        # 浅色
bash scripts/install.sh dark   # 深色
```

装完注销重登一次。安装脚本纯本地运行：只装本仓的 GlassGate 自有资产（GTK/Shell 样式、图标、光标、壁纸），不联网、不 clone 任何上游项目。脚本可逆：`bash scripts/uninstall.sh` 可卸载全套并复位设置。

## 血统与许可

GlassGate 的 GTK/Shell CSS 是 [MacTahoe-gtk-theme](https://github.com/vinceliuice/MacTahoe-gtk-theme)（MIT，© vinceliuice / WhiteSur Developers；MIT 全文见 [`NOTICE`](NOTICE)）的**派生作品**，以其为结构基底。MacTahoe-icon-theme 与 WhiteSur-cursors（GPL-3.0）仅在立项期作过垫底，**现已不再使用、也不再安装**；Blur My Shell（GPL-3.0）是可选的、由用户自行安装的运行时扩展。完整归属见 [`NOTICE`](NOTICE)。

GlassGate 以 **GPL-3.0** 发布（见 [`LICENSE`](LICENSE)）。

## 与 Apple 无隶属

GlassGate 是独立的开源项目，**与 Apple Inc. 无任何隶属、背书或赞助关系**。本项目的图标、光标、壁纸均为自绘原创，不打包任何苹果原图、壁纸、字体（含 SF Pro）与商标；文中提及「macOS」「Golden Gate」仅为描述性指称，点名本主题所诠释的视觉语言。
