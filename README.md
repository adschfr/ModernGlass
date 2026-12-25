# ModernGlass

**A clean, minimal player setup for [mpv](https://mpv.io).** Glass controls that stay out of the way, HDR and Dolby Vision Profile 5 in the right colors, and a shortcut for everything.

A fork of [Demetter/ModernGlass](https://github.com/Demetter/ModernGlass).

<img src="assets/menu-shortcuts.png" alt="Right-click menu with keyboard shortcuts" width="100%">

## Install

macOS and Linux, with mpv 0.39 or newer:

```sh
git clone https://github.com/adschfr/ModernGlass.git
cd ModernGlass
./install.sh
```

Restart mpv. Files that get replaced are saved first, and your own settings are kept. If you already have an `mpv.conf`, copy what you need from [this one](mpv.conf).

On Windows, copy the files by hand as described in the [original guide](https://github.com/Demetter/ModernGlass#installation).

## What you get

- **Less CPU load.** Decoding runs on the graphics chip, and the controls are only redrawn when something changes.
- **HDR on macOS**, with a switch in the menu.
- **Keyboard shortcuts** for every menu item. All of them can be changed.
- **Correct thumbnail colors** for HDR videos. Dolby Vision is approximate.
- **One Dock icon** on macOS.
- **Tidy menus**: each audio device once, long names shortened.
- **Volume and progress bar fixes** by akFace ([#8](https://github.com/Demetter/ModernGlass/pull/8)).

**CPU load**, in percent of one core:

| | Before | Now |
| --- | ---: | ---: |
| mpv alone, without and with `hwdec` | 132 % | 13 % |
| ModernGlass, controls hidden | 19 % | 12 % |
| ModernGlass, controls visible | 26 % | 17.5 % |

<sub>4K Dolby Vision (HEVC, 24 fps) on Apple Silicon with mpv 0.42, single short runs, so expect a few points of variation. Both ModernGlass rows use hardware decoding.</sub>

## Shortcuts

| Key | | Key | |
| --- | --- | --- | --- |
| <kbd>Space</kbd> | Pause | <kbd>H</kbd> | HDR on/off |
| <kbd>A</kbd> | Audio tracks | <kbd>F</kbd> | Fullscreen |
| <kbd>C</kbd> | Subtitles (captions) | <kbd>S</kbd> | Screenshot |
| <kbd>T</kbd> | Speed (tempo) | <kbd>I</kbd> | Statistics |
| <kbd>N</kbd> | Playlist (next up) | <kbd>Shift</kbd>+<kbd>L</kbd> | Loop |
| <kbd>O</kbd> | Audio output | <kbd>Shift</kbd>+<kbd>T</kbd> | Keep on top |
| <kbd>Shift</kbd>+<kbd>C</kbd> | Chapters | <kbd>Shift</kbd>+<kbd>M</kbd> | Shuffle (mix) |
| <kbd>V</kbd> | Video tracks | <kbd>M</kbd> | Mute |
| <kbd>Q</kbd> | Quit | | |

In an open list, press the number next to an entry: <kbd>A</kbd> <kbd>2</kbd> picks the second audio track, <kbd>C</kbd> <kbd>0</kbd> turns subtitles off. <kbd>↑</kbd> <kbd>↓</kbd> and <kbd>Enter</kbd> work too. The same key or <kbd>Esc</kbd> closes it.

**Change a key** in `script-opts/modernz.conf`. An empty value turns it off:

```ini
key_hdr=F6
key_audio=
```

Or in `input.conf`, which always wins:

```
x script-binding modernz/hdr
```

Menus and button tooltips show the key that works. `menu_shortcuts=no` hides them.

## More

[All options](docs/USER_OPTS.md) · [Mouse controls](docs/CONTROLS.md) · [Translations](docs/TRANSLATIONS.md) · [Original project](https://github.com/Demetter/ModernGlass)

## Credits and license

[ModernGlass](https://github.com/Demetter/ModernGlass) by Demetter, based on [ModernZ](https://github.com/Samillion/ModernZ) by Samillion and mpv's [osc.lua](https://github.com/mpv-player/mpv/blob/master/player/lua/osc.lua). ModernZ comes from [dexeonify/ModernX](https://github.com/dexeonify/mpv-config/blob/main/scripts/modernx.lua), [cyl0/ModernX](https://github.com/cyl0/ModernX) and [maoiscat/mpv-osc-modern](https://github.com/maoiscat/mpv-osc-modern).

[LGPL-2.1](LICENSE), like the original. Font: [Inter](https://rsms.me/inter/) ([OFL 1.1](fonts/Inter-LICENSE.txt)). Icons: [Fluent System Icons](https://github.com/microsoft/fluentui-system-icons) (MIT) and [Material Symbols](https://github.com/google/material-design-icons) (Apache 2.0).
