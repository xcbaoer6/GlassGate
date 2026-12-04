#!/usr/bin/env python3
"""GlassGate cursor builder: SVG -> multi-size PNG (cairosvg) -> Xcursor binary.

Xcursor writer implemented from the public Xcursor file format specification
(libXcursor / freedesktop Xcursor format):
  File header : CARD32 magic 'Xcur' (0x72756358 LE), CARD32 header size = 16,
                CARD32 version = 0x00010000, CARD32 ntoc, then ntoc TOC entries.
  TOC entry   : CARD32 type, CARD32 subtype (= nominal size), CARD32 position.
  Image chunk : CARD32 header size = 36, CARD32 type = 0xfffd0002,
                CARD32 subtype (= nominal size), CARD32 version = 1,
                CARD32 width, CARD32 height, CARD32 xhot, CARD32 yhot,
                CARD32 delay (ms), then width*height CARD32 pixels (ARGB,
                premultiplied, stored little-endian = BGRA byte order).
Animated cursors carry one image chunk per frame per size; all chunks of a
size share the size's TOC subtype, frames are told apart by file order/delay.

Run with the venv python that has cairosvg + Pillow:
  /tmp/gg-venv/bin/python scripts/build-cursors.py
Hotspots are defined on the 256 master canvas and scaled proportionally.
"""
import io, os, re, struct, sys, shutil

try:
    import cairosvg
    from PIL import Image
except ImportError as e:
    sys.exit(f"missing dependency {e}; run with /tmp/gg-venv/bin/python")

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, "cursors", "src")
OUTDIR = os.path.join(ROOT, "cursors", "GlassGate", "cursors")
SIZES = [24, 32, 48, 64, 96]
FRAME_MS = 60
FRAMES = 8

# name -> (xhot, yhot) on the 256 master canvas
HOTSPOTS = {
    "default": (52, 26), "pointer": (108, 20), "text": (128, 128),
    "crosshair": (128, 128), "wait": (128, 128), "progress": (52, 26),
    "help": (52, 26), "move": (128, 128), "copy": (52, 26),
    "alias": (52, 26), "no-drop": (52, 26), "not-allowed": (128, 128),
    "grab": (128, 64), "grabbing": (128, 64),
    "col-resize": (128, 128), "row-resize": (128, 128),
    "e-resize": (232, 128), "w-resize": (24, 128),
    "n-resize": (128, 24), "s-resize": (128, 232),
    "ne-resize": (208, 48), "nw-resize": (48, 48),
    "se-resize": (208, 208), "sw-resize": (48, 208),
    "ew-resize": (128, 128), "ns-resize": (128, 128),
    "nesw-resize": (128, 128), "nwse-resize": (128, 128),
    "all-scroll": (128, 128), "zoom-in": (100, 100), "zoom-out": (100, 100),
    "cell": (128, 128), "context-menu": (52, 26), "vertical-text": (128, 128),
}
ANIMATED = {"wait", "progress"}
# rotation centre of the spinner group per animated cursor (master canvas)
SPIN_CENTER = {"wait": (128, 128), "progress": (182, 182)}

# X11 / freedesktop traditional aliases -> standard name
ALIASES = {
    "left_ptr": "default", "right_ptr": "default", "top_left_arrow": "default",
    "hand2": "pointer", "hand": "pointer", "hand1": "grab",
    "xterm": "text", "ibeam": "text", "watch": "wait",
    "left_ptr_watch": "progress", "question_arrow": "help",
    "fleur": "move", "size_all": "move", "plus": "crosshair", "cross": "crosshair",
    "sb_h_double_arrow": "ew-resize", "sb_v_double_arrow": "ns-resize",
    "bd_double_arrow": "nwse-resize", "fd_double_arrow": "nesw-resize",
    "top_left_corner": "nw-resize", "top_right_corner": "ne-resize",
    "bottom_left_corner": "sw-resize", "bottom_right_corner": "se-resize",
    "top_side": "n-resize", "bottom_side": "s-resize",
    "left_side": "w-resize", "right_side": "e-resize",
    "sb_left_arrow": "w-resize", "sb_right_arrow": "e-resize",
    "sb_up_arrow": "n-resize", "sb_down_arrow": "s-resize",
    "size_hor": "ew-resize", "size_ver": "ns-resize",
    "size_fdiag": "nesw-resize", "size_bdiag": "nwse-resize",
    "h_double_arrow": "col-resize", "v_double_arrow": "row-resize",
    "openhand": "grab", "closedhand": "grabbing",
    "link": "alias", "dnd-link": "alias", "dnd-copy": "copy",
    "dnd-move": "move", "dnd-no-drop": "no-drop", "dnd-ask": "help",
    "circle": "not-allowed", "forbidden": "not-allowed", "dnd-none": "not-allowed",
    "cross_reverse": "cell", "diamond_cross": "cell",
}

def render_frame(svg_text, name, frame, size):
    if name in ANIMATED and frame:
        cx, cy = SPIN_CENTER[name]
        angle = frame * (360 // FRAMES)
        svg_text = svg_text.replace('<g id="spinner">',
            f'<g id="spinner" transform="rotate({angle} {cx} {cy})">', 1)
    png = cairosvg.svg2png(bytestring=svg_text.encode(),
                           output_width=size, output_height=size)
    return Image.open(io.BytesIO(png)).convert("RGBA")

def pixels_bgra_premul(img):
    out = bytearray()
    for r, g, b, a in img.getdata():
        out += bytes((b * a // 255, g * a // 255, r * a // 255, a))
    return bytes(out)

def write_xcursor(path, images):
    """images: list of (nominal_size, img, xhot, yhot, delay_ms)"""
    header_len, toc_len = 16, 12
    pos = header_len + toc_len * len(images)
    chunks, toc = [], []
    for size, img, xh, yh, delay in images:
        data = pixels_bgra_premul(img)
        chunk = struct.pack("<9I", 36, 0xFFFD0002, size, 1,
                            img.width, img.height, xh, yh, delay) + data
        toc.append(struct.pack("<3I", 0xFFFD0002, size, pos))
        chunks.append(chunk)
        pos += len(chunk)
    with open(path, "wb") as f:
        f.write(b"Xcur" + struct.pack("<3I", header_len, 0x00010000, len(images)))
        for t in toc:
            f.write(t)
        for c in chunks:
            f.write(c)

def main():
    os.makedirs(OUTDIR, exist_ok=True)
    built = []
    for name in sorted(HOTSPOTS):
        src = os.path.join(SRC, name + ".svg")
        with open(src) as fh:
            svg = fh.read()
        hx, hy = HOTSPOTS[name]
        frames = FRAMES if name in ANIMATED else 1
        images = []
        for size in SIZES:
            xh = max(0, min(size - 1, round(size * hx / 256)))
            yh = max(0, min(size - 1, round(size * hy / 256)))
            for fr in range(frames):
                img = render_frame(svg, name, fr, size)
                images.append((size, img, xh, yh, FRAME_MS if frames > 1 else 0))
        write_xcursor(os.path.join(OUTDIR, name), images)
        built.append(name)
    for alias, target in sorted(ALIASES.items()):
        shutil.copyfile(os.path.join(OUTDIR, target), os.path.join(OUTDIR, alias))
    print(f"built {len(built)} cursors, {len(ALIASES)} aliases -> {OUTDIR}")

if __name__ == "__main__":
    main()
