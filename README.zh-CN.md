# GlassGate

**一个开源的 GNOME 主题：资产全部自绘，视觉语言取自 macOS 27「Golden Gate」，装在你现有的 GNOME 桌面上。**

English: [README.md](README.md)

GlassGate 是一个**主题**——不是发行版，不是桌面环境。它装在你已经在用的 GNOME 桌面之上，只动外观这一层：

- `gtk/` — GTK 主题（CSS），覆盖 GTK3 与 GTK4/libadwaita 可及的范围：全系统统一收紧的窗口圆角、贴边侧边栏、更统一的工具栏
- `shell/` — GNOME Shell 主题：顶栏、悬浮玻璃 Dock、活动概览、锁屏
- `icons/` — 自绘 SVG 图标主题，严格遵循 freedesktop 图标主题规范与图标命名规范，含 symbolic 单色图标，各尺寸按光学尺寸原则单独简化
- `cursors/` — 自绘光标，按 Xcursor 格式打包，热点逐个校准
- `wallpapers/` — 为本主题自绘/生成的配套壁纸

全部视觉数值（圆角、玻璃不透明度、间距、色值）收敛于一份**设计令牌**，GTK 与 Shell 两套样式都由令牌生成，CSS 里不许散写魔法数。

## 现状

**立项 / 框定阶段。** 设计底稿（框定书）已定稿，存于项目本地工作文件、不随仓发布；项目宪法在 [`AGENTS.md`](AGENTS.md)。GlassGate 自绘资产尚未落地；下方安装脚本目前装的仍是上游 MacTahoe 的样子，作为垫底。

## 路线图

1. **核心版先行**——Dock 高频应用图标、文件夹图标、光标整套、壁纸，以及 GTK/Shell 样式的「27 增量」调校（圆角、侧边栏、工具栏、玻璃不透明度、活动窗口区分）
2. **长尾后补**——图标覆盖按 freedesktop 命名规范逐批扩；没覆盖的应用靠图标主题继承垫底
3. **逐版验活**——每版在 Ubuntu LTS 与最新 Fedora 上，浅色+深色、100%/200% 缩放，截图过目

## 先睹垫底效果

```bash
bash scripts/install.sh        # 浅色
bash scripts/install.sh dark   # 深色
```

装完注销重登一次。脚本可逆，还原命令写在脚本末尾。（当前装的是上游 MacTahoe 主题/图标与 WhiteSur 光标作垫底，将逐件换成 GlassGate 自绘资产。）

## 血统与许可

GlassGate 是 [MacTahoe-gtk-theme](https://github.com/vinceliuice/MacTahoe-gtk-theme)（MIT，© vinceliuice）的**派生作品**，以其为结构基底。垫底与运行时组件包括 MacTahoe-icon-theme、WhiteSur-cursors、Blur My Shell（均为 GPL-3.0）。完整归属见 [`NOTICE`](NOTICE)。

GlassGate 以 **GPL-3.0** 发布（见 [`LICENSE`](LICENSE)）。

## 与 Apple 无隶属

GlassGate 是独立的开源项目，**与 Apple Inc. 无任何隶属、背书或赞助关系**。本项目的图标、光标、壁纸均为自绘原创，不打包任何苹果原图、壁纸、字体（含 SF Pro）与商标；文中提及「macOS」「Golden Gate」仅为描述性指称，点名本主题所诠释的视觉语言。
