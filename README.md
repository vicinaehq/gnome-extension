<div align="center" style="margin-bottom: 40px;">
  <h1>Vicinae Gnome Extension</h1>
</div>

<div align="center" style="margin-bottom: 30px;">
  <a href="https://vicinae.com">
    <img src="https://raw.githubusercontent.com/dagimg-dot/vicinae-gnome-extension/main/src/assets/icons/vicinae.svg" alt="Vicinae" width="100">
  </a>
</div>

<!-- download badge -->
<p align="center" style="margin-bottom: 30px;">
  <a href="https://github.com/dagimg-dot/vicinae-gnome-extension/releases/latest">
    <img src="https://img.shields.io/github/v/release/dagimg-dot/vicinae-gnome-extension?label=Download&style=for-the-badge" alt="Download">
  </a>
  <a href="https://github.com/dagimg-dot/vicinae-gnome-extension/releases">
    <img src="https://img.shields.io/github/downloads/dagimg-dot/vicinae-gnome-extension/total?label=Downloads&style=for-the-badge" alt="Downloads">
  </a>
</p>

<p align="center">
  Supercharge your <a href="https://github.com/vicinaehq/vicinae">Vicinae</a> launcher experience
</p>

## Features

- Clipboard and Window management APIs through DBus
  - allowing you to interact with clipboard and windows from vicinae window
- Protect sensitive apps (like password managers) by blocking clipboard access
- Launcher window that mimics layer-shell protocol
  - closes the overview when it opens
  - asks Vicinae to close when you click away or switch windows (needs a Vicinae release that handles the `closerequested` signal)

> **Note:** GNOME decides where the launcher opens. It is centered when **Center New Windows** is on (the default on GNOME 50); enable it in GNOME Tweaks → Windows or with `gsettings set org.gnome.mutter center-new-windows true`.

## Installation

1. Download the `.shell-extension.zip` from the [latest release](https://github.com/dagimg-dot/vicinae-gnome-extension/releases/latest)
2. Install using: `gnome-extensions install --force <filename>`
3. Restart GNOME Shell or log out/in
4. Enable the extension in GNOME Extensions app
5. Restart your vicinae server if it's running

## Supported Languages

| Language | Translation |
| --- | --- |
| English | Built in |
| Spanish (Español) | [`po/es.po`](./po/es.po) |

> **Note:** Don't see your language? You can add it, no coding needed. There are only about 35 short texts to translate.

### Add a language

You need `git`, [Bun](https://bun.sh) and `gettext` (install it with your package manager).

1. Fork and clone this repository
2. Create the file for your language, replacing `fr` with your [language code](https://www.gnu.org/software/gettext/manual/html_node/Usual-Language-Codes.html) (or a regional one like `pt_BR`):
   ```bash
   bun run po:new fr
   ```
3. Open `po/fr.po` in a text editor or [Poedit](https://poedit.net) and fill in each `msgstr`. Keep tags like `<b>` and `<tt>` as they are:
   ```po
   msgid "Settings"
   msgstr "Paramètres"
   ```
4. Check it for mistakes:
   ```bash
   bun run po:check
   ```
5. Add your language to the table above and open a pull request

To improve an existing translation, edit its `.po` file and open a pull request.

## Development

> Check out [DEVELOPMENT.md](./DEVELOPMENT.md)

## License

This software is distributed under MIT license. See the license file for details.
