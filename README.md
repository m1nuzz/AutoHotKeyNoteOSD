# AutoHotKey Note OSD

An AutoHotkey v2 script that displays a customizable text overlay on your screen with drag-and-drop support.

## Features

- Display text from a file as an always-on-top overlay
- Drag the overlay to any position (toggle with F3)
- Adjust transparency (F2)
- Show/hide overlay (F4)
- Recreate overlay (F5)
- Reset position (F1)
- Auto-detects file encoding (UTF-8, UTF-16, CP1251)

## Requirements

- Windows 10/11
- [AutoHotkey v2.0+](https://www.autohotkey.com/)

## Installation

1. Clone or download this repository
2. Create a `text.txt` file in the same directory with your desired overlay text
3. Run `note-osd.ahk` with AutoHotkey v2

## Controls

| Key | Action |
|-----|--------|
| F1 | Reset overlay position to (100, 100) |
| F2 | Cycle transparency (30% increments) |
| F3 | Toggle drag mode on/off |
| F4 | Show/hide overlay |
| F5 | Recreate overlay (reload text file) |
| Ctrl+F12 | Exit script |

## Usage

1. **Drag Mode**: Press F3 to enable drag mode, then left-click and hold on the overlay to move it. Press F3 again to disable.
2. **Transparency**: Press F2 repeatedly to cycle through transparency levels.
3. **Hide/Show**: Press F4 to hide the overlay, press again to show it.

## Files

- `note-osd.ahk` - Main script
- `text.txt` - Text content for the overlay (create this file)

## License

MIT License
