# Selection Popup on Alt

A tiny Zotero 7 plugin that hides the text-selection popup in the reader. Hold **Alt** while selecting text to show it for that selection.

## Why

Zotero's selection popup is intrusive if you mostly read without annotating. This plugin makes it opt-in: invisible by default, summoned with Alt.

## Install

1. Download `selection-popup-on-alt.xpi` from the [latest release](https://github.com/fuchsi3010/zotero-selection-popup-on-alt/releases/latest).
2. In Zotero: **Tools → Plugins → ⚙ → Install Plugin From File…** and pick the `.xpi`.

Updates are automatic.

## Use

- Select text normally → no popup.
- Hold **Alt** before releasing the mouse → popup appears for that selection.
- Click elsewhere → popup vanishes.

Works in the PDF reader and (best-effort) in the EPUB / snapshot readers.

## Build from source

```sh
zip -r selection-popup-on-alt.xpi manifest.json bootstrap.js
```

That's it — no toolchain, two files.

## Compatibility

- Zotero 7.x (tested on 7.0.24)
- Zotero 10.x (tested on 10.0.11)
- Zotero 11.x (tested on 11.0)

## License

MIT — see [LICENSE](LICENSE).
