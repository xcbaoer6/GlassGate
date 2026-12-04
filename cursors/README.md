# cursors/

自绘光标，按 Xcursor 格式打包。热点坐标逐个校准，忙碌动画帧数与转速留调校记录。

## 风格

玻璃质自绘（design/tokens.md §4 色板）：白色半透玻璃填充（#FFFFFF → #D9E2F0 纵向渐变）+ 深描边（`color.ink` #0B1026）+ 顶部高光；强调蓝 `color.accent` #0A84FF 用于转圈领头点与放大镜符号，禁止类用 `color.danger` #FF453A。与 macOS 光标神似但全部自绘，不描摹苹果资产。

## 构建

```sh
/tmp/gg-venv/bin/python scripts/build-cursors.py
```

源图 `cursors/src/<name>.svg`（256×256 母版）→ cairosvg 渲染 24/32/48/64/96 五档 → `scripts/build-cursors.py` 内自研 Xcursor writer 打包（格式依据公开的 Xcursor 文件格式规范：文件头 magic `Xcur`、version 0x10000、TOC、image chunk type 0xfffd0002、delay 字段；不依赖 xcursorgen）。成品在 `cursors/GlassGate/cursors/`，主题描述 `cursors/GlassGate/index.theme` 与 `cursor.theme`。

## 热点表（@256 母版画布坐标，打包时按比例缩放至各档位）

| 光标 | 热点 | 说明 |
|---|---|---|
| default | 52, 26 | 箭头尖内侧 |
| pointer | 108, 20 | 指尖 |
| text | 128, 128 | 工字中心 |
| crosshair | 128, 128 | 十字中心 |
| wait | 128, 128 | 转圈中心（动画） |
| progress | 52, 26 | 箭头尖；右下小转圈（动画） |
| help | 52, 26 | 箭头 + 问号牌 |
| move | 128, 128 | 四向箭头中心 |
| copy | 52, 26 | 箭头 + 加号牌 |
| alias | 52, 26 | 箭头 + 链环牌 |
| no-drop | 52, 26 | 箭头 + 禁止牌 |
| not-allowed | 128, 128 | 禁止圈中心 |
| grab | 128, 64 | 张开手掌心上方 |
| grabbing | 128, 64 | 握拳上方 |
| col-resize / ew-resize | 128, 128 | 左右双向箭头中心 |
| row-resize / ns-resize | 128, 128 | 上下双向箭头中心 |
| e-resize | 232, 128 | 右箭头尖 |
| w-resize | 24, 128 | 左箭头尖 |
| n-resize | 128, 24 | 上箭头尖 |
| s-resize | 128, 232 | 下箭头尖 |
| ne-resize | 208, 48 | 右上箭头尖 |
| nw-resize | 48, 48 | 左上箭头尖 |
| se-resize | 208, 208 | 右下箭头尖 |
| sw-resize | 48, 208 | 左下箭头尖 |
| nesw-resize | 128, 128 | 右上–左下对角双向中心 |
| nwse-resize | 128, 128 | 左上–右下对角双向中心 |
| all-scroll | 128, 128 | 四向箭头 + 中心点 |
| zoom-in / zoom-out | 100, 100 | 放大镜镜心 |
| cell | 128, 128 | 十字格中心 |
| context-menu | 52, 26 | 箭头 + 菜单牌 |
| vertical-text | 128, 128 | 横置工字中心 |

## 动画调校记录

- wait：8 帧旋转圆点（8 点环，领头点为强调蓝、其余按 0.11 步进递减不透明度），每帧旋转 45°，帧间隔 60 ms，整圈 480 ms。
- progress：箭头静止，右下小转圈同 wait 参数（8 帧 × 60 ms，绕 182,182 旋转）。

## 别名（X11 传统名，构建时复制成品）

left_ptr / right_ptr / top_left_arrow → default；hand2 / hand → pointer；hand1 / openhand → grab；closedhand → grabbing；xterm / ibeam → text；watch → wait；left_ptr_watch → progress；question_arrow / dnd-ask → help；fleur / size_all / dnd-move → move；plus / cross → crosshair；sb_h_double_arrow / size_hor → ew-resize；sb_v_double_arrow / size_ver → ns-resize；bd_double_arrow / size_bdiag → nwse-resize；fd_double_arrow / size_fdiag → nesw-resize；h_double_arrow → col-resize；v_double_arrow → row-resize；top_left_corner → nw-resize；top_right_corner → ne-resize；bottom_left_corner → sw-resize；bottom_right_corner → se-resize；top_side / sb_up_arrow → n-resize；bottom_side / sb_down_arrow → s-resize；left_side / sb_left_arrow → w-resize；right_side / sb_right_arrow → e-resize；link / dnd-link → alias；dnd-copy → copy；dnd-no-drop → no-drop；circle / forbidden / dnd-none → not-allowed；cross_reverse / diamond_cross → cell。共 50 个别名。
