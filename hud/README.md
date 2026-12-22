# Natro Macro UI customization

Experimental main-window redesign on the `hud-development` branch.

## Main window changes

- Dark navy main-window surface and dark Windows title bar.
- Rounded window corners and a restrained slate border where supported by Windows.
- Light Segoe UI text with warm gold section-heading accents.
- Native controls are assigned the Windows dark control theme.
- Standard push buttons are flattened for a less bulky appearance.
- Existing tabs, controls, settings, and event handlers remain in place.

The theme is applied automatically when the main GUI finishes initializing. The separate `hud/HUD.ahk` file is optional and is not needed to see these changes.

## Compatibility and testing

This uses Windows DWM and UxTheme APIs. Some styling details depend on the Windows version and its active visual-style support. The source has been updated on `hud-development`, but the GUI still needs a real launch test on Windows with AutoHotkey v2. If a control renders incorrectly or the app fails to start, report the error and a screenshot.
