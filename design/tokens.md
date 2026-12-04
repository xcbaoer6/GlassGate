# 设计令牌 · GlassGate Design Tokens v0.1

> 本文件是全仓唯一数值源头（框定书术语 6）。GTK / Shell 两套 CSS 与全部自绘资产
> （图标、光标、壁纸）只许引用本表数值，不许在样式文件里散写魔法数。
> 改风格 = 改本表，再由令牌生成样式；不许反向从 CSS 里倒推。

## 1. 画布与网格（图标）

| 令牌 | 值 | 说明 |
|---|---|---|
| `canvas.icon` | 256 × 256 | 图标母版画布，viewBox `0 0 256 256` |
| `icon.bleed` | 8 px | 图标主体四周最小留白（光学对齐可 ±4） |
| `icon.keyline` | 圆 Ø208 / 方 208×208 / 横矩形 224×160 / 竖矩形 160×224 | 键线网格（框定书借词 3），四类外形等视觉重量 |

## 2. 圆角（Golden Gate 口径：全系统统一收紧）

| 令牌 | 值 | 用途 |
|---|---|---|
| `radius.app-icon` | 57 px @256（= 22.3% 边长） | 应用图标 squircle 圆角，全图标统一，不许逐个即兴 |
| `radius.window` | 10 px | 窗口圆角（27 增量：由 Tahoe 的 16–20 收紧至 10，全系统一个数） |
| `radius.popover` | 10 px | 菜单、弹窗、通知，与 window 同值 = 「统一」的字面落实 |
| `radius.button` | 6 px | 按钮、输入框 |
| `radius.dock` | 15 px @实尺寸 | Dock 浮层圆角（Part 0 修订：原 18 → 15，据 macOS 27 UI Kit 转录 corners 15） |
| `radius.folder-tab` | 6 px @256 | 文件夹凸耳圆角 |

## 3. 玻璃材质（液态玻璃近似层）

| 令牌 | 值 | 说明 |
|---|---|---|
| `glass.fill.light` | rgba(246, 246, 250, 0.62) | 浅色玻璃底（顶栏、Dock、侧边栏） |
| `glass.fill.dark` | rgba(36, 36, 44, 0.55) | 深色玻璃底 |
| `glass.fill.min-opacity` | 0.55 | 不透明度下限（盲点 1：对比度保底，任何玻璃层不许低于此值） |
| `glass.blur` | 24 px | 背景模糊半径目标值（Shell 侧由 blur 扩展实现，GTK 侧以半透明纯色近似） |
| `glass.saturate` | 1.4 | 玻璃层饱和度提升 |
| `glass.edge.top` | inset 0 1px 0 rgba(255,255,255,0.50) | 顶部高光描边 |
| `glass.edge.side` | 1px solid rgba(255,255,255,0.18) | 侧边描边（深色下 0.12） |
| `glass.inner` | inset 0 -12px 24px rgba(10,16,40,0.08) | 玻璃内阴影（下沉感） |

## 4. 色板（锚：壁纸左暖右冷——浅色版沙金/米色占左半 → 柔灰 → 灰蓝 → 右端靛蓝，紫只作过渡带；深色版深靛蓝场 + 银蓝高光。口径以《保真清单》§8 为准，壁纸取色只许引用下方 wallpaper.* 专组）

| 令牌 | 值 | 用途 |
|---|---|---|
| `color.ink` | #0B1026 | 深空底色基、深色玻璃描边基（壁纸深色版最深场 = `wallpaper.dark.deep`，同值） |
| `color.indigo` | #2B3A8F | 通用靛蓝；壁纸深色版中段瓣色同值（`wallpaper.dark.indigo`），浅色版右端靛蓝场见 `wallpaper.light.indigo` |
| `color.violet` | #6D4AC8 | 通用点缀紫；**壁纸内不许直接用此值成面**，只许以 wallpaper.*.violet-band 的低饱和过渡带形态出现 |
| `color.magenta` | #B04A9E | 通用点缀（≤15% 面积）；**壁纸内禁用**——品红在壁纸里只许是过渡带的低饱和紫，永不成面（《保真清单》§8 硬禁区） |
| `color.accent` | #0A84FF | 系统强调蓝（链接、选中、进度） |
| `color.accent.top` | #5AC8FA | 强调蓝渐变顶（图标内蓝面积的统一光源方向） |
| `color.label` | #1D1D1F | 浅色底主文字 |
| `color.label.secondary` | rgba(60,60,67,0.60) | 浅色底次级文字 |
| `color.success` | #30D158 | 状态绿 |
| `color.warning` | #FFD60A | 状态黄 |
| `color.danger` | #FF453A | 状态红（注意：信号灯**不**与 danger 同源，见下方信号灯专组） |

### 壁纸专组（wallpaper.*，Part 5 新增，2026-12-05）

> 出处：《保真清单》§8——官方 Golden Gate 抽象壁纸为层叠花瓣/折纸式大曲线，
> 浅色版左暖沙金/米色 → 柔灰 → 右深靛蓝，紫只是过渡带；深色版深靛蓝 + 银蓝高光。
> 本组是壁纸的唯一取色源：SVG 源稿（wallpapers/*.svg）中的渐变停靠色只许取自本组，
> 不许在源稿里另写未登记色值。构图纪律：大形个位数、边缘柔和融合；
> **面积纪律：紫带（violet-band）只作两段主色之间的窄过渡，合计 ≤10% 画面；
> 品红（color.magenta）在壁纸内为零面积。**

浅色版（左暖右冷，停靠色按画面自左向右）：

| 令牌 | 值 | 构图位置与面积纪律 |
|---|---|---|
| `wallpaper.light.sand` | #EAC98F | 左端暖沙金场，左侧主色，约占左 1/3 |
| `wallpaper.light.beige` | #F2E7D3 | 左中暖米色高光瓣面，沙金向柔灰的缓冲，约 15–20% |
| `wallpaper.light.grey` | #D9D7D8 | 中央柔灰过渡场，约 15–20% |
| `wallpaper.light.violet-band` | #A79BC4 | 柔灰与灰蓝之间的低饱和紫过渡带，窄带 ≤10%，不许扩成面 |
| `wallpaper.light.bluegrey` | #8FA3BE | 右中灰蓝瓣面，约 15% |
| `wallpaper.light.indigo` | #2C3A75 | 右端深靛蓝场，右侧主色，约占右 1/4 |

深色版（同一构图骨架换材质：深靛蓝场 + 银蓝高光边 + 紫只在过渡带）：

| 令牌 | 值 | 构图位置与面积纪律 |
|---|---|---|
| `wallpaper.dark.deep` | #0B1026 | 最深场（同 `color.ink`），下半与边缘的主底，约 35% |
| `wallpaper.dark.base` | #131A3D | 深靛蓝基底场，全幅打底 |
| `wallpaper.dark.indigo` | #2B3A8F | 中段瓣面靛蓝（同 `color.indigo`），约 20% |
| `wallpaper.dark.sheen` | #46588F | 瓣面银蓝倾向的中间调，柔光带，约 15% |
| `wallpaper.dark.violet-band` | #5A4A8A | 低饱和紫过渡带，窄带 ≤10%，不许扩成面 |
| `wallpaper.dark.silver` | #B9C8E4 | 银蓝高光：只许出现在瓣形交界的细高光边与柔光晕，线/带状，≤5% |

### 信号灯专组（titlebutton，Part 0 保真清单补登，2026-12-05）

> 出处：macOS 信号灯确切色值多源一致（Parfait / trace-ui 实现文档转录苹果规格）；
> 与上方 iOS 语义状态色 danger #FF453A / warning #FFD60A / success #30D158 **三个全对不上**，
> 故独立成组，CSS 画信号灯只许引用本组，不许拿状态色充数。详见内部《保真清单》§3（debug/参考/）。

| 令牌 | 值 | 说明 |
|---|---|---|
| `titlebutton.close` | #FF5F57 | 关窗（红） |
| `titlebutton.minimize` | #FEBC2E | 最小化（黄） |
| `titlebutton.maximize` | #28C840 | 全屏/缩放（绿） |
| `titlebutton.inactive.light` | #D6D6D6 | 非活动窗口三钮统一灰（浅色档；「变灰」行为为规格值，具体灰阶为通行实现近似值） |
| `titlebutton.inactive.dark` | #5A5A5E | 非活动窗口三钮统一灰（深色档，近似值） |
| `titlebutton.glyph` | rgba(0,0,0,0.55) | 悬停符号色（深色符号压亮底；符号只在悬停组态出现，平时不许常驻） |
| `titlebutton.size` | 12 px | 圆点直径 |
| `titlebutton.spacing` | 8 px | 组内间距（左边距 12 px） |

## 5. 图标内部渐变与高光（光源：正上方）

| 令牌 | 值 | 说明 |
|---|---|---|
| `icon.gradient.angle` | 180°（正上 → 正下） | 全部图标主体渐变统一方向，不许斜向 |
| `icon.gloss` | 线性 white 0.38 → 0，止于 45% 高度 | 图标上半的玻璃高光层 |
| `icon.inner-line` | inset 0 1px 0 rgba(255,255,255,0.35) | 图标内顶高光线 |
| `icon.folder.front` | #6FD3FF → #1293E8 | 文件夹前脸（自有蓝，不抄苹果原色值） |
| `icon.folder.back` | #4FB6F5 → #0E7CD6 | 文件夹后背（比前脸深一档） |
| `icon.face.base` | #FFD60A → #FF9F0A | 笑脸底（黄 → 橙） |
| `icon.gear.base` | #C7C7CC → #8E8E93 | 设置齿轮（银灰金属） |
| `icon.compass.base` | #FFFFFF → #E8F1FC | 浏览器罗盘盘面 |
| `icon.terminal.base` | rgba(28,28,34,0.92) → rgba(16,16,22,0.96) | 终端深色玻璃 |

## 6. 阴影层级

| 令牌 | 值 | 用途 |
|---|---|---|
| `shadow.1` | 0 1px 2px rgba(0,0,0,0.18) | 按钮、卡片贴面 |
| `shadow.2` | 0 4px 12px rgba(10,16,40,0.22) | 图标在浅色底上的落影 @256 母版 |
| `shadow.3` | 0 12px 32px rgba(10,16,40,0.30) | Dock、弹窗浮层 |
| `shadow.window.active` | 0 16px 48px rgba(10,16,40,0.35) | 活动窗口（27 增量：与非活动拉开差距） |
| `shadow.window.inactive` | 0 4px 16px rgba(10,16,40,0.18) | 非活动窗口 |

## 7. 光学尺寸（小尺寸简化规则，框定书借词 2）

| 档位 | 规则 |
|---|---|
| 256 / 128 | 母版全细节：高光、内阴影、渐变层次全开 |
| 64 / 48 | 删内阴影，描边加粗至母版 1.25×，高光保留 |
| 32 | 只留主体轮廓 + 一层渐变 + 符号本体；符号线宽 ≥ 14 px @256 等效 |
| 16 | 单独过目档：符号线宽 ≥ 22 px @256 等效，删一切装饰，底形可实心化 |

## 8. 间距与顶栏/Dock（Shell 侧引用）

| 令牌 | 值 |
|---|---|
| `shell.topbar.height` | 34 px（Part 0 复核后保留：目标内容行 24pt 与 GNOME 图标点击区冲突，验收看构成不看此数，见《保真清单》§1） |
| `dock.icon.size` | 40 px（Part 0 修订：原 48 → 40；27 UI Kit 默认档 36 @1512pt 逻辑宽，40 为 GNOME 常见逻辑宽下的等效验收档——项目决定，非苹果原值） |
| `dock.padding` | 8 px |
| `dock.gap` | 9 px（Part 0 修订：原 6 → 9，据 UI Kit 节距 45 = 图标 36 + gap 9） |
| `dock.margin.bottom` | 4 px（Part 0 新增：UI Kit 示例中 Dock 盘底距屏底 4） |
| `dock.running-dot` | #707070（Part 3 新增登记：《保真清单》§2 转录值——运行指示点色，随盘明暗自适应观感；深色盘上取 `color.label.on-dark` alpha 档 rgba(245,245,247,0.75)，与既有 `.app-grid-running-dot` 一致） |
| `dock.running-dot.size` | 4 px（Part 3 新增登记：《保真清单》§2：指示点 4×4，距图标 3） |
| `space.unit` | 4 px（全部间距取其整数倍） |
| `appgrid.icon.size` | 64 px（Part 1 新增：应用网格图标基准档；写在 `.overview-icon` 节点上——GNOME 46 的 BaseIcon 只从该节点读 icon-size，网格内实际档位由布局按页面尺寸在 96/64/48/32/24/16 中取能装下的最大档） |
| `appgrid.spacing` | 12 px（Part 1 新增：`.icon-grid` row/column-spacing = space.unit ×3，上游 GNOME 46 量级） |
| `appgrid.spacing.max` | 36 px（Part 1 新增：max-row/column-spacing = space.unit ×9） |
| `appgrid.page-padding` | 24 px 纵 / 18 px 横（Part 1 新增：`.icon-grid` page-padding；横向 18 为上游 GNOME 46 原值，非 space.unit 整数倍，照录） |

> ⚠️ Part 1 实证教训（2026-12-05，东京机 GNOME 46.0）：`appgrid.*` 这组数不是纯视觉量——
> 它们连同 `.overview-icon` 的 padding 一起进 IconGridLayout 的「装入判定」
> （首项实测尺寸 × 行列数 + 间距 + 页边距 ≤ 页面尺寸，逐档试 96→16，全不过回落 16px）。
> 间距/padding 写大，图标反而被压到最小档：旧值 spacing 36/max 72 + `.overview-icon`
> padding 6px 曾把整个网格压成 16px 小点、标签全截断。改这组数前先想清判定账。

## 9. 派生色登记（CSS 实测盘点后补登，2026-12-05 深审修复）

> 原则：CSS 里出现的每一个 hex / rgba 都必须能在本表（含本节）找到出处。
> 本节登记的是有明确派生关系的色阶——不是散写的魔法数，而是下列令牌的
> 系统性派生（反相 / 实色化 / 明暗一档 / alpha 档）。派生规则写清后，
> 新增 CSS 只许用已登记值；再出现未登记值即违规。

| 派生令牌 | 值 | 来源令牌 | 派生方式 | 使用场景 |
|---|---|---|---|---|
| `color.white` | #FFFFFF | —（基础色，icon.gloss / glass.edge 的 RGB 本体） | 本体 | 图标高光、深色底上的前景与描边；其 alpha 系列 rgba(255,255,255,*) 即 white 的透明档 |
| `color.black` | #000000 | —（基础色，shadow.1 的 RGB 本体） | 本体 | 阴影本体；rgba(0,0,0,*) 为其 alpha 档 |
| `color.ink.rgb` | rgb(11,16,38) | `color.ink` #0B1026 | hex→RGB 展开 | rgba(11,16,38,*) 为 ink 的 alpha 档（如 GTK 浮层底） |
| `shadow.rgb` | rgb(10,16,40) | `shadow.2/3` 等阴影令牌的 RGB 本体 | 本体 | rgba(10,16,40,*) 系列阴影/内阴影 alpha 档 |
| `glass.fill.light.solid` | #F6F6FA | `glass.fill.light` rgba(246,246,250,0.62) | 玻璃 RGB 实色化（去 alpha） | GTK 浅色不透明底 |
| `glass.fill.dark.solid` | #24242C | `glass.fill.dark` rgba(36,36,44,0.55) | 玻璃 RGB 实色化（去 alpha） | GTK 深色不透明底 |
| `color.label.on-dark` | #F5F5F7 | `color.white` + `glass.fill.light` RGB | 白色向玻璃浅色 RGB(246,246,250) 微偏的近白实色（245,245,247） | 深色场景主文字（Shell 全域、pad-osd 描边/填充）；其 alpha 档为 rgba(245,245,247,*) |
| `color.label.on-dark.secondary` | rgba(235,235,245,*) | `color.label.on-dark` | 近白 RGB 下沉一档至 (235,235,245) 后取 alpha（0.40–0.85 多档） | 深色场景次级文字色阶（Shell） |
| `color.label.rgb` | rgb(29,29,31) | `color.label` #1D1D1F | hex→RGB 展开 | rgba(29,29,31,*) 为 label 的 alpha 档 |
| `color.label.secondary.rgb` | rgb(60,60,67) | `color.label.secondary` rgba(60,60,67,0.60) | RGB 本体 | rgba(60,60,67,*) 各 alpha 档 |
| `color.accent.rgb` | rgb(10,132,255) | `color.accent` #0A84FF | hex→RGB 展开 | rgba(10,132,255,*) 为 accent 的 alpha 档 |
| `color.accent.top.rgb` | rgb(90,200,250) | `color.accent.top` #5AC8FA | hex→RGB 展开 | rgba(90,200,250,*) 为 accent.top 的 alpha 档 |
| `color.danger.rgb` | rgb(255,69,58) | `color.danger` #FF453A | hex→RGB 展开 | rgba(255,69,58,*) 为 danger 的 alpha 档 |
| `color.warning.rgb` | rgb(255,214,10) | `color.warning` #FFD60A | hex→RGB 展开 | rgba(255,214,10,*) 为 warning 的 alpha 档 |
| `surface.unfocused.light` | #ECECF0 | `glass.fill.light.solid` #F6F6FA | 实色玻璃底明度下压一档（每通道 −10 左右） | GTK 浅色非活动（backdrop）窗口/工具栏/actionbar 底色 |
| `surface.unfocused.dark` | #1E1E26 | `glass.fill.dark.solid` #24242C | 实色玻璃底明度下压一档 | GTK 深色非活动（backdrop）底色 |
| `surface.base.dark` | #1C1C24 | `glass.fill.dark.solid` #24242C | 再下压一档的深色内容基底（28,28,36） | GTK 深色 base/content/text-view 底色 |
| `surface.raised.dark` | #2E2E38 | `glass.fill.dark.solid` #24242C | 实色玻璃底明度上抬一档（46,46,56） | GTK 深色卡片/凸起面（card、thumbnail、弹层、infobar）；rgba(46,46,56,*) 为其实色 RGB 的 alpha 档 |
| `color.danger.pressed` | #D70015 | `color.danger` #FF453A | danger 按压态：明度/饱和向深红收一档 | Shell 窗口关闭按钮 :active、截图录制按钮 :active |
| `color.warning.orange` | #FF9F0A | `icon.face.base` 终点 #FF9F0A | 图标令牌跨域复用（同一值、同一「警示橙」语义） | Shell 顶栏录屏/隐私指示点、结束会话与 polkit 警告文字 |
| `titlebutton.close.hover` | #D9514A | `titlebutton.close` #FF5F57 | 同色加深一档：每通道 ×0.85 取整（255→217 / 95→81 / 87→74） | GTK 信号灯关窗钮 :hover 圆盘 |
| `titlebutton.close.pressed` | #B8453F | `titlebutton.close.hover` #D9514A | 再加深一档：每通道 ×0.85 取整（217→184 / 81→69 / 74→63） | GTK 信号灯关窗钮 :active 圆盘 |
| `titlebutton.minimize.hover` | #D8A027 | `titlebutton.minimize` #FEBC2E | 同色加深一档：每通道 ×0.85 取整（254→216 / 188→160 / 46→39） | GTK 信号灯最小化钮 :hover 圆盘 |
| `titlebutton.minimize.pressed` | #B88821 | `titlebutton.minimize.hover` #D8A027 | 再加深一档：每通道 ×0.85 取整（216→184 / 160→136 / 39→33） | GTK 信号灯最小化钮 :active 圆盘 |
| `titlebutton.maximize.hover` | #22AA36 | `titlebutton.maximize` #28C840 | 同色加深一档：每通道 ×0.85 取整（40→34 / 200→170 / 64→54） | GTK 信号灯最大化钮 :hover 圆盘 |
| `titlebutton.maximize.pressed` | #1D902E | `titlebutton.maximize.hover` #22AA36 | 再加深一档：每通道 ×0.85 取整（34→29 / 170→144 / 54→46） | GTK 信号灯最大化钮 :active 圆盘 |
| `titlebutton.ring` | rgba(0,0,0,0.18) | `color.black` | black 本体取 alpha 0.18（backdrop 态取 0.12） | GTK 信号灯圆盘外 1px 同色系深色描边（径向渐变外圈） |
| `sidebar.selection.light` | rgba(29,29,31,0.10) | `color.label` #1D1D1F | label RGB 取 alpha 0.10（《保真清单》§4：浅色选中高亮为黑 8–10% 级柔和灰） | GTK 浅色侧边栏选中行底 |
| `sidebar.selection.dark` | rgba(255,255,255,0.15) | `color.white` | white 本体取 alpha 0.15（§7：深色选中高亮为白 20% 级，GTK 侧取 0.15 防与内容区同亮） | GTK 深色侧边栏选中行底 |

已归并回令牌的旧值（不再登记、CSS 中已清除）：#3395FF（hover 蓝）→
`color.accent.top` #5AC8FA；#0070E0（active 蓝）→ `color.accent` #0A84FF；
#FF6961（hover 红）→ `color.danger` #FF453A。

> 实现手法注记（Part 6 兜底，2026-12-05）：信号灯圆盘原由径向渐变（radial-gradient）绘制（Part 2），
> 东京 GNOME 46 运行时实测 GTK 解析器不渲染该渐变、钮面回落为灰色默认盘且符号常驻。
> 已改实心圆实现：按钮盒约束到 `titlebutton.size` 12px + border-radius 999px + background-color 实填，
> `titlebutton.ring` 改用 inset box-shadow；本组令牌值全部不变，仅绘画手法变更。四份 GTK CSS 注释中同步注明。
