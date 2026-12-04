# GlassGate

**An open-source GNOME theme with hand-drawn assets, in the visual language of macOS 27 "Golden Gate" — built on your existing GNOME desktop.**

中文版：[README.zh-CN.md](README.zh-CN.md)

GlassGate is a **theme** — not a distribution, not a desktop environment. It installs on top of the GNOME desktop you already run and changes only the appearance layer:

- `gtk/` — GTK theme (CSS) covering GTK 3 and the reachable surface of GTK 4 / libadwaita: unified, tighter window corner radius; edge-to-edge sidebars; unified toolbars
- `shell/` — GNOME Shell theme: top bar, floating glass Dock overlay, overview, lock screen
- `icons/` — hand-drawn SVG icon theme, strictly following the freedesktop Icon Theme Specification and Icon Naming Specification, with symbolic monochrome icons and per-size optical simplification
- `cursors/` — hand-drawn cursor set packaged in Xcursor format, with calibrated hotspots
- `wallpapers/` — original wallpapers drawn/generated for the theme

All visual values (corner radius, glass opacity, spacing, colors) live in a single set of **design tokens** that both the GTK and Shell styles are generated from — no magic numbers scattered through CSS.

## Status

**Framing / project setup phase.** The design brief (framing document) is fixed and kept with the project's local working files — it is not shipped in this repository; the project constitution is in [`AGENTS.md`](AGENTS.md). No GlassGate-drawn assets have landed yet; the interim installer below still applies the upstream MacTahoe look as a placeholder.

## Roadmap

1. **Core set first** — Dock high-frequency app icons, folder icons, full cursor set, wallpapers, and the "27 delta" tuning of the GTK/Shell styles (radius, sidebars, toolbars, glass opacity, active-window distinction)
2. **Long tail later** — icon coverage expanded batch by batch against the freedesktop naming spec; uncovered apps fall back through icon-theme inheritance
3. **Per-release verification** — each release screenshot-checked on Ubuntu LTS and current Fedora, light + dark, 100% and 200% scaling

## Try the placeholder look

```bash
bash scripts/install.sh        # light
bash scripts/install.sh dark   # dark
```

Then log out and back in. The script is reversible; see its header for the restore commands. (This currently installs the upstream MacTahoe theme/icons and WhiteSur cursors as placeholders — they will be replaced by GlassGate's own assets piece by piece.)

## Lineage & license

GlassGate is a **derivative work** of [MacTahoe-gtk-theme](https://github.com/vinceliuice/MacTahoe-gtk-theme) (MIT, © vinceliuice), used as the structural base. Placeholder and runtime components include MacTahoe-icon-theme, WhiteSur-cursors and Blur My Shell (all GPL-3.0). Full attributions live in [`NOTICE`](NOTICE).

GlassGate is licensed under **GPL-3.0** (see [`LICENSE`](LICENSE)).

## Not affiliated with Apple

GlassGate is an independent open-source project. It is **not affiliated with, endorsed by, or sponsored by Apple Inc.** All icons, cursors and wallpapers in this project are original works drawn for it; no Apple artwork, wallpapers, fonts (including SF Pro), or trademarks are bundled. "macOS" and "Golden Gate" are referenced descriptively only, to name the visual language this theme interprets.
