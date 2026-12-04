# icons/

GlassGate 自绘 SVG 图标主题，按 freedesktop 图标主题规范组织。

## 结构

```
icons/GlassGate/
├── index.theme            # 主题定义（Inherits=Adwaita,hicolor，长尾靠继承垫底）
├── scalable/              # 母版（256 画布，Type=Scalable）
│   ├── apps/              # 应用图标（GNOME 核心 + 常用第三方，标准名 + 别名）
│   ├── places/            # 文件夹全变体、主目录、回收站、服务器
│   ├── mimetypes/         # 文件类型（纸形 + 折角 + 类型徽记）
│   └── devices/           # 硬盘/U盘/光盘/手机/打印机/输入设备
├── 16x16/                 # 关键图标的专用简化母版（光学尺寸，非缩放）
│   ├── apps/  places/  mimetypes/  devices/
└── symbolic/              # 单色符号图标（currentColor 语义，fill #000）
    ├── status/  actions/  places/
```

光标不在本目录：源与成品在 `cursors/`，安装时由 `scripts/install.sh`
把 `cursors/GlassGate/cursors/` 与 `cursor.theme` 合并进本主题目录，
`index.theme` 以本文件为准。

## 口径

- 命名先查 freedesktop 图标命名规范；别名与主图同文件复制。
- 全部图标 SVG 代码绘制（渐变/高光/圆角参数化，数值见 `design/tokens.md`），
  16px 关键图标单独简化并过目，不许只靠缩放。
- symbolic 图标无渐变无高光，粗线实心，随系统前景色染色。

## 别名台账（同图多名，逐个登记）

别名一律同文件复制（仅文件头注释改记别名名），不许用符号链接，
不许让别名指到语义不同的图。已登记的别名族：

- 帮助族（同一张蓝底白圆问号图）：`help-browser`（主名）、`org.gnome.Help`、
  `org.gnome.Yelp`、`yelp`——GNOME 帮助的 .desktop 请求 `org.gnome.Yelp`，
  此名曾缺位导致 Dock 回落 Adwaita 救生圈图标，Part 4 已补齐。
- 废纸篓族：`user-trash` = `trashcan_empty`；`user-trash-full` = `trashcan_full`
  （Part 4 重画为无盖银灰网格篓后两名同步换新）。
- 显示应用族（非别名、分工两件）：`view-app-grid-symbolic`（symbolic/actions，
  GNOME Shell / dash-to-dock / ubuntu-dock 的 show-apps 钮实际解析名，单色网格）
  与 `view-app-grid`（scalable/apps，彩色版，银灰 squircle + 彩色小方块阵列）；
  另有 `16x16/apps/view-app-grid.svg` 光学简化版。

## 16px 专用简化版名录（对账单）

修复后 `icons/GlassGate/16x16/` 四个目录的全部文件名，逐个列全，
作为以后审计的对账单（由 `ls` 生成，增删 16px 图标时同步更新本节）：


### 16x16/apps/（16 个）

- `chromium.svg`
- `code.svg`
- `firefox.svg`
- `org.gimp.GIMP.svg`
- `org.gnome.Calculator.svg`
- `org.gnome.Calendar.svg`
- `org.gnome.Nautilus.svg`
- `org.gnome.Photos.svg`
- `org.gnome.Settings.svg`
- `org.gnome.Software.svg`
- `org.gnome.Terminal.svg`
- `org.gnome.TextEditor.svg`
- `org.inkscape.Inkscape.svg`
- `org.mozilla.Thunderbird.svg`
- `view-app-grid.svg`
- `vlc.svg`

### 16x16/places/（11 个）

- `folder-documents.svg`
- `folder-download.svg`
- `folder-music.svg`
- `folder-pictures.svg`
- `folder-remote.svg`
- `folder-videos.svg`
- `folder.svg`
- `user-desktop.svg`
- `user-home.svg`
- `user-trash-full.svg`
- `user-trash.svg`

### 16x16/mimetypes/（11 个）

- `application-pdf.svg`
- `application-x-executable.svg`
- `audio-x-generic.svg`
- `font-x-generic.svg`
- `image-x-generic.svg`
- `package-x-generic.svg`
- `text-x-generic.svg`
- `video-x-generic.svg`
- `x-office-document.svg`
- `x-office-presentation.svg`
- `x-office-spreadsheet.svg`

### 16x16/devices/（2 个）

- `drive-harddisk.svg`
- `drive-removable-media.svg`
