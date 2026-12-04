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
