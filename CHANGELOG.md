# Changelog

All notable changes to ClipboardCycle will be documented in this file.

This project follows a simple versioning format: `MAJOR.MINOR.PATCH`.

## [1.0.0] - Initial Release

### Added
- Clipboard history with support for up to 50 unique text entries.
- Automatic capture of copied text.
- Duplicate entries move to the newest position.
- `Alt + V` to paste the oldest copied text.
- `Alt + Shift + V` to paste the newest copied text.
- Left and Right Arrow navigation through clipboard history.
- Enter and Tab to confirm text insertion.
- Esc and Ctrl + Z to cancel the current insertion.
- Visual clipboard history chooser.
- Keyboard shortcut to clear clipboard history.
- Clipboard-friendly text insertion without modifying the Windows clipboard.

### Notes
- Supports AutoHotkey v2.
- Text-only clipboard history.
- History is stored in memory and resets when the script exits.
