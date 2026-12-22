# Natro Macro UI customization

The main Natro Macro window now has an experimental dark color theme on the `hud-development` branch.

## What changed in the actual app

- Main window background: dark navy.
- Main-window text: light gray with Segoe UI typography.
- Underlined section headings: warm gold accent.
- Existing tabs, controls, settings, and event handlers are kept in place.

This changes the real Natro Macro window created by `submacros/natro_macro.ahk`; it is not necessary to launch the standalone `HUD.ahk` to see the theme.

## Separate HUD prototype

`HUD.ahk` remains an optional standalone companion window. It is not the main interface and is not required for the built-in theme.

The main-window theme has been updated in source but still needs to be launched and visually checked on Windows with AutoHotkey v2. If the UI fails to start or any controls become hard to read, report the error and a screenshot.
