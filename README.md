# GlowTrail

A glowing trail for the mouse on Windows, in one small program written in [Blood](https://github.com/anomalyco/blood).

| ![A pink and violet trail with a ring where the mouse was clicked](docs/synthwave.png) | ![A long trail in all the colors of the rainbow](docs/rainbow.png) |
| --- | --- |

- **Twelve color presets**: Synthwave, Ice, Toxic, Ember, Plasma, Sakura, Gold, Aqua, Crimson, Spectrum (the whole trail changes its color over time), Rainbow (all colors at once along the trail), and three colors of your own.
- **Thickness, length, glow, fade and smoothness** can all be changed.
- **Sparks** on fast movements and **click ripples** where a mouse button was pressed.
- **Out of the way**: clicks go right through the trail, and it can hide while a fullscreen game or video is in front.
- **Several monitors**, also with different scaling.
- **Keeps itself up to date**, and goes online for nothing else.

## Getting started

1. Download `GlowTrail.exe` from the [latest release](https://github.com/AlaCLD/GlowTrail/releases/latest) and put it where it can stay. It is a single file, and there is nothing to install.
2. Start it. The program isn't signed, so Windows may say that it protected your PC. *More info > Run anyway* starts it.
3. There is no window. A glowing dot appears in the notification area next to the clock, and clicking it opens a menu with everything there is to choose. If the dot isn't there, look behind the little arrow.

**Ctrl+Alt+T** switches the trail on and off. *Launch at startup* in the menu starts it together with Windows.

It is made for 64-bit Windows 11. Windows 10 should do as well, but has not been tried. The processor has to have AVX2, which nearly all have had since about 2015.

GlowTrail is new and has run on very few PCs. If something is wrong on yours, please open an issue.

To remove it, switch off *Launch at startup*, quit it from the menu, and delete the exe and the folder `%APPDATA%\GlowTrail`.

### Updates

Since version 2.1, GlowTrail keeps itself up to date. Once a day it asks GitHub for the latest release of this project. If there is a newer one, it downloads it, and puts it in place the next time GlowTrail starts. *Restart and update* in the menu does it at once. If the new version doesn't start, the old one comes back by itself and stays.

- That is all it ever uses the internet for. Nothing about you or your PC is sent, apart from the internet address that every website sees.
- A download is only used if it comes from this project's releases, has the SHA-256 checksum that GitHub names for it, and says it is the version it should be.
- *Update by itself* in the menu turns it off. *Look for a new version now* works either way.
- `GlowTrail.exe` has to be in a folder you can write to without administrator rights. Versions before 2.1 have to be replaced by hand once.

## Settings

The menu changes `%APPDATA%\GlowTrail\settings.ini`. *Edit settings file…* opens it, and every change applies as soon as the file is saved. Lines that make no sense are ignored, and numbers are kept within their limits.

| Line | What it is | Values |
| --- | --- | --- |
| `preset` | the colors | listed in the file |
| `custom` | outside, middle and inside of the preset `custom` | three colors like `5B2BFF` |
| `width` | thickness in pixels | 1 to 40 |
| `length` | longest trail in pixels | 20 to 4000 |
| `glow` | how far it glows, in pixels | 0 to 80 |
| `fade` | seconds until it is gone | 0.05 to 5 |
| `taper` | how thin the end gets | 0 to 1 |
| `follow` | how closely it follows the mouse | 0.05 to 1 |
| `sparks`, `clicks` | sparks on fast movements, rings on clicks | `true`, `false` |
| `high_contrast` | a dark outline for white pages | `true`, `false` |
| `hide_fullscreen` | no trail in fullscreen games and videos | `true`, `false` |
| `updates` | looks for new versions once a day and installs them | `true`, `false` |

Pixels are those of a screen at 100 % scaling. On other screens everything grows accordingly.

Next to it, `update.json` says when GlowTrail last looked for a new version, and what came of it. A downloaded one waits there as `update.exe`.

## Building

`build.bat` makes `GlowTrail.exe`. It needs Blood and what Blood needs to compile for Windows. `blood test --release` runs the checks, among them updates from a pretend GitHub on the same PC with damaged downloads and a version that does not start. With `GLOWTRAIL_PICTURES` set to a folder, they also leave pictures of the trails there.

| Folder | What is in it |
| --- | --- |
| `draw` | the trail and how it becomes pixels. Knows nothing about Windows |
| `app` | the settings, the window with the trail, the icon and its menu, the updates |
| `win` | what is needed of Windows |
| `main` | the beginning and the end |
| `tools/finish` | puts the icon and the version into the program |

With the environment variable `GLOWTRAIL_FOLDER`, the program keeps its settings in that folder and runs next to another one. With `--quiet` it has no icon and can't be seen. Both are for trying things out. `--update` is what the program itself uses: it looks for a new version, gets it, and ends.

## Licences

GlowTrail contains parts of Blood's standard library (copyright (c) 2026 Anomaly, MIT). Its text is in `licenses`.
