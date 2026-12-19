# Moe Clock (KDE Plasma 6 Widget)

![KDE Plasma 6](https://img.shields.io/badge/KDE_Plasma-6.0%2B-1d99f3?logo=kde&logoColor=white)
![Themes](https://img.shields.io/badge/themes-60-ff69b4)
![License](https://img.shields.io/github/license/kilobyt1/moe-clock-plasmoid)
![Repo Size](https://img.shields.io/github/repo-size/kilobyt1/moe-clock-plasmoid)
![Stars](https://img.shields.io/github/stars/kilobyt1/moe-clock-plasmoid?style=social)

A retro-style digital clock plasmoid for **KDE Plasma 6** that renders the time using sprite themes from [journey-ad/Moe-Counter](https://github.com/journey-ad/Moe-Counter) (60 themes including `moebooru`, `moebooru-h`, `gelbooru`, `rule34`, `asoul`, `capoo-1`, `capoo-2`, `miku`, `minecraft`, `nixietube-1`, and more).

> **Credits:** All digit sprite themes in `contents/assets/themes/` come from **[journey-ad/Moe-Counter](https://github.com/journey-ad/Moe-Counter)**. Full credit for the sprite collections belongs to the Moe-Counter project and the original artists of each theme.

---

## Screenshots

### Desktop Clock
![Moe Clock Desktop Preview](screenshots/clock-preview.jpg)

### Settings & Live Preview
![Moe Clock Settings General](screenshots/settings-general.jpg)

### Theme Selector (60 Themes)
![Moe Clock Theme Selector](screenshots/settings-themes.jpg)

---

## Features

- **60 built-in sprite themes** (`0`–`9` in GIF/PNG) selectable right from the widget settings dialog.
- **Live preview** (`04:25`) inside the settings window before applying changes.
- **12/24-hour format** and optional **seconds** display.
- **Colon separator (`:`)** with optional blinking every second.
- **Custom colon sprite support**: drop a `colon.gif` or `colon.png` into `contents/assets/themes/<theme>/` and set `"hasColon": true` in `contents/ui/Themes.js` to replace the default pixel dots.
- **Crisp pixel art mode** (nearest-neighbor rendering / smoothing disabled) so retro sprites stay sharp.
- **Configurable sprite height & spacing**, plus a toggle for the default Plasma widget background.
- Supports both **desktop (`planar`)** and **panel (`horizontal`/`vertical`)** form factors.

---

## Project Structure

```text
moe-clock-plasmoid/
├── metadata.json
├── Containerfile
├── run-preview.sh
├── LICENSE
├── README.md
├── screenshots/
└── contents/
    ├── assets/themes/       # 60 sprite themes (0–9, GIF/PNG) from Moe-Counter
    ├── config/
    │   ├── config.qml
    │   └── main.xml
    └── ui/
        ├── configGeneral.qml
        ├── main.qml
        └── Themes.js
```

---

## Installation (KDE Plasma 6)

```bash
git clone https://github.com/kilobyt1/moe-clock-plasmoid.git
cd moe-clock-plasmoid
kpackagetool6 -t Plasma/Applet -i .
```

To update an already installed version:

```bash
kpackagetool6 -t Plasma/Applet -u .
```

Then right-click your desktop → **Add Widgets…** → **Moe Clock**.

---

## Testing Without Installing KDE Plasma

If you are not running KDE Plasma as your desktop environment, you can preview the widget in an isolated **Podman** container using the included `Containerfile` and `run-preview.sh` script:

```bash
# Desktop mode (default)
./run-preview.sh planar 640x320

# Panel mode
./run-preview.sh horizontal 360x64
```

- The first run builds the `moe-clock-preview` image (Fedora + `plasma-sdk` + `plasma-desktop` containment + `dbus-daemon`).
- Your host timezone (`/etc/localtime`) is mounted read-only so the clock displays local time.
- Right-click the widget → **Configure Moe Clock…** to open settings.
- Hold left-click on the widget in `planar` mode to enter Edit Mode and drag its resize handles.
- When finished, you can remove the preview image with `podman rmi moe-clock-preview`.

---

## Credits & License

- Widget code is licensed under the **MIT License** — see [LICENSE](LICENSE).
- Digit sprite assets in `contents/assets/themes/` are sourced from **[journey-ad/Moe-Counter](https://github.com/journey-ad/Moe-Counter)**. All rights to those sprites belong to their respective creators and upstream maintainers.
