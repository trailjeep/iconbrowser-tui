# iconbrowser-tui

Browse and search system & user icons in the terminal with [fzf](https://github.com/junegunn/fzf),
and copy the full path of the selected icon to the clipboard.

Built by adapting [DCoderUltra/fontpreview-tui](https://codeberg.org/DCoderUltra/fontpreview-tui).

## Search paths

By default it searches:

- `/usr/share/icons`
- `/usr/share/pixmaps`
- `~/.local/share/icons`
- `~/.icons`

Override with the `ICONBROWSER_DIRS` env var (space-separated paths):

```bash
ICONBROWSER_DIRS="/opt/custom-icons ~/my-icons" iconbrowser
```

## Usage

Run `iconbrowser` and type to filter. Enter copies the full path of the
selected icon to the clipboard. The list shows basenames; the copied value is
the full path. ESC/Ctrl-C exits cleanly without copying.

```
Icon > firefox
```

## Dependencies

- `fzf`
- `magick` (ImageMagick) — used to upscale icons to a 48×48 preview
- `xclip` (X11) or `wl-copy` (Wayland)
- Icon preview (optional): `ueberzugpp`, `chafa`, or kitty icat (in the kitty terminal)

Icons are upscaled to 48×48 for the preview pane (nearest-neighbor, so
small theme icons stay sharp instead of blurring), then handed to the
renderer. SVG icons are rasterized by ImageMagick, so they preview too.

Search is exact-substring with path-aware ranking (`--scheme=path`), so a
query like `fire` puts icons whose *name* starts with `fire` first instead
of arbitrary mid-path matches.

## Install

```bash
make install          # -> /usr/bin/iconbrowser-tui
make local_install    # symlink from any local bin dir
```

## Files

Icons are discovered among `*.png`, `*.svg`, and `*.xpm` files. Duplicate
paths are de-duplicated; identical basenames from different themes are kept
(disambiguate by searching the full path).
