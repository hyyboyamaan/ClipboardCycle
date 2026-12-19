# ClipboardCycle

**A lightweight AutoHotkey v2 clipboard manager that lets you cycle through previously copied text using simple keyboard shortcuts.**

ClipboardCycle makes it easier to reuse multiple copied text snippets without repeatedly opening Windows Clipboard History.

## Screenshots

### Clipboard History

![Clipboard History](./Demo2.png)

### Navigation

![Navigation](./Demo3.png)

### History Selection

![History Selection](./Demo1.png)

## Features

- Clipboard history with up to 50 unique text entries.
- Automatic capture of copied text.
- Duplicate entries move to the newest position.
- Cycle through previously copied text.
- Access the oldest and newest copied entries.
- Visual clipboard history chooser.
- Text insertion without modifying the Windows clipboard.
- Lightweight background operation.

## Requirements

- Windows
- [AutoHotkey v2](https://www.autohotkey.com/)

## Installation

1. Install AutoHotkey v2.
2. Download `ClipboardCycle.ahk` from this repository.
3. Double-click the downloaded script.
4. ClipboardCycle will run in the background.

## Keyboard Shortcuts

| Shortcut | Action |
|---|---|
| `Alt + V` | Paste oldest copied text |
| `Alt + Shift + V` | Paste newest copied text |
| `Right Arrow` | Cycle to next history item |
| `Left Arrow` | Cycle to previous history item |
| `Enter` | Confirm insertion |
| `Tab` | Confirm insertion |
| `Esc` | Cancel and undo insertion |
| `Ctrl + Z` | Cancel insertion |
| `Ctrl + Alt + C` | Open visual history chooser |
| `Ctrl + Alt + X` | Clear clipboard history |

## How It Works

ClipboardCycle monitors copied text and maintains an internal history of up to 50 unique entries.

- New copied text is added to history.
- Duplicate entries are moved to the newest position.
- Arrow keys let you navigate through saved entries.
- Selected text is inserted without replacing the actual Windows clipboard contents.

## Limitations

- Supports text only. Images and files are not supported.
- History is stored in RAM and clears when the script exits.
- Maximum history capacity is 50 unique entries.
- Undo behavior may vary depending on the application.

## Contributing

Suggestions, bug reports, and improvements are welcome! Feel free to open an issue or submit a pull request.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.

---

Made with ❤️ using AutoHotkey v2.
