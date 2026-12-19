# ClipboardCycle

**A lightweight AutoHotkey v2 clipboard manager that lets you cycle through previously copied text using simple keyboard shortcuts.**

ClipboardCycle makes it easier to reuse multiple copied text snippets without repeatedly opening Windows Clipboard History or copying the same content again.

## Features

## Screenshots

### Clipboard History
![ClipboardCycle Clipboard History](Demo2.png)

### Navigation
![ClipboardCycle Navigation](Demo3.png)

### History Selection
![ClipboardCycle History Selection](Demo1.png)

---

## Features
- **Clipboard history:** Keeps up to 50 unique text entries in memory.
- **Cycle through copies:** Navigate between previously copied text using your keyboard.
- **Oldest and newest access:** Quickly start with either the oldest or newest copied entry.
- **Visual history chooser:** Open a visual list of your saved clipboard entries.
- **Clipboard-friendly:** Inserts text without modifying your actual Windows clipboard.
- **Lightweight:** Runs in the background with minimal overhead.
- **No installation wizard:** Just run the AutoHotkey script.

## Requirements

- Windows
- [AutoHotkey v2](https://www.autohotkey.com/)

## Installation

1. Install AutoHotkey v2 from the official website.
2. Download `ClipboardCycle.ahk` from this repository.
3. Double-click the downloaded `.ahk` file.
4. ClipboardCycle will run in the background.

## Keyboard Shortcuts

| Shortcut | Action |
|---|---|
| `Alt + V` | Paste the oldest copied text |
| `Alt + Shift + V` | Paste the newest copied text |
| `Right Arrow` | Cycle to the next history item |
| `Left Arrow` | Cycle to the previous history item |
| `Enter` | Confirm the current insertion |
| `Tab` | Confirm the current insertion |
| `Esc` | Cancel and undo the current insertion |
| `Ctrl + Z` | Cancel the current insertion |
| `Ctrl + Alt + C` | Open visual clipboard history chooser |
| `Ctrl + Alt + X` | Clear clipboard history |

## How It Works

ClipboardCycle monitors copied text and maintains an internal history of up to 50 unique entries.

- New copied text is added to the history.
- Duplicate entries are moved to the newest position.
- You can navigate through the history using the arrow keys.
- Selected text is inserted without replacing the contents of your Windows clipboard.

## Limitations

- Only text entries are supported. Images and files are not supported.
- Clipboard history is stored in RAM and is cleared when the script exits.
- The history is limited to 50 unique entries.
- The undo behavior may vary depending on the application in which the text is inserted.

## Contributing

Suggestions, bug reports, and improvements are welcome! Feel free to open an issue or submit a pull request.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.

---

Made with ❤️ using AutoHotkey v2.
