# Herdr App: Space name tooltip

Hover over a space in the expanded sidebar to read its full name. For expandable conversations with this tooltip included, use [Space conversations](https://github.com/danielpradilla/herdr-space-conversations) instead.

## Install

Use Herdr App 0.1.21 on macOS. Start the app once before installation.

```sh
git clone https://github.com/danielpradilla/herdr-space-tooltip.git
cd herdr-space-tooltip
sh install.sh
```

The installer uses `HERDR_APP_HOME` (default: `~/.config/herdr-app`). It stops if the destination exists. It does not change your layout or shortcuts.

The installer applies the changes to a copy of Herdr App 0.1.21’s `sheet-side` mod. It needs the Unix `patch` command.

In your personal layout, find the block with `"id": "spaces"`. Change only its `content.mod` from `sheet-side` to `space-tooltip`. Keep the other properties. Restore `sheet-side` to undo the change.

If you use the default layout, first run this command with Herdr App open:

```sh
herdr-app do layout.clone '{"name":"main","as":"custom"}'
```

Edit `layouts/custom.json` under your app home. Reuse that layout for other mods.
