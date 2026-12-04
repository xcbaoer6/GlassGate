# GlassGate

**An open-source GNOME theme with hand-drawn assets, in the visual language of macOS 27 "Golden Gate" — built on your existing GNOME desktop.**

中文版：[README.zh-CN.md](README.zh-CN.md)

GlassGate is a **theme** — not a distribution, not a desktop environment. It installs on top of the GNOME desktop you already run and changes only the appearance layer:

- `gtk/` — GTK theme (CSS) covering GTK 3 and the reachable surface of GTK 4 / libadwaita: unified, tighter window corner radius; edge-to-edge sidebars; unified toolbars
- `shell/` — GNOME Shell theme: top bar, floating glass Dock overlay, overview, lock screen
- `icons/` — hand-drawn SVG icon theme, strictly following the freedesktop Icon Theme Specification and Icon Naming Specification, with symbolic monochrome icons and per-size optical simplification: 351 SVG files covering 226 original artworks (the remainder are same-artwork alias copies under standard freedesktop names)
- `cursors/` — hand-drawn cursor set (34 states) packaged in Xcursor format, with calibrated hotspots
- `wallpapers/` — original wallpapers drawn/generated for the theme

All visual values (corner radius, glass opacity, spacing, colors) live in a single set of **design tokens** (`design/tokens.md`, including its derived-color register) that both the GTK and Shell styles draw from — no unregistered magic numbers scattered through CSS.

## Status

**v0.1.0 — first release.** The full core set has landed: the GTK and Shell styles, the self-drawn icon theme, the full cursor set and the wallpapers are all GlassGate's own assets. The framing document is kept with the project's local working files — it is not shipped in this repository; the project constitution is in [`AGENTS.md`](AGENTS.md).

## Roadmap

1. **Core set (done in v0.1.0)** — Dock high-frequency app icons, folder icons, full cursor set, wallpapers, and the "27 delta" tuning of the GTK/Shell styles (radius, sidebars, toolbars, glass opacity, active-window distinction)
2. **Long tail later** — icon coverage expanded batch by batch against the freedesktop naming spec; uncovered apps fall back through icon-theme inheritance
3. **Per-release verification** — each release screenshot-checked on Ubuntu LTS and current Fedora, light + dark, 100% and 200% scaling

## Install

```bash
bash scripts/install.sh        # light
bash scripts/install.sh dark   # dark
```

Then log out and back in. The installer is purely local: it installs only GlassGate's own assets from this repository (GTK/Shell styles, icons, cursors, wallpapers) — it downloads nothing and clones no upstream project. It is reversible: `bash scripts/uninstall.sh` removes everything and resets the settings.

## Lineage & license

GlassGate's GTK/Shell CSS is a **derivative work** structurally based on [MacTahoe-gtk-theme](https://github.com/vinceliuice/MacTahoe-gtk-theme) (MIT, (c) vinceliuice / WhiteSur Developers; full MIT text in [`NOTICE`](NOTICE)). MacTahoe-icon-theme and WhiteSur-cursors (GPL-3.0) were used only as interim placeholders during setup and are **no longer used or installed**; Blur My Shell (GPL-3.0) is an optional, user-installed runtime extension. Full attributions live in [`NOTICE`](NOTICE).

GlassGate is licensed under **GPL-3.0** (see [`LICENSE`](LICENSE)).

## Not affiliated with Apple

GlassGate is an independent open-source project. It is **not affiliated with, endorsed by, or sponsored by Apple Inc.** All icons, cursors and wallpapers in this project are original works drawn for it; no Apple artwork, wallpapers, fonts (including SF Pro), or trademarks are bundled. "macOS" and "Golden Gate" are referenced descriptively only, to name the visual language this theme interprets.
