# Natro HUD

A standalone AutoHotkey v2 overlay prototype for Natro Macro.

## Run
1. Keep this folder inside your Natro Macro directory.
2. Start Natro Macro normally.
3. Run `hud/HUD.ahk` with AutoHotkey v2.

## Current prototype
- Always-on-top compact dark overlay.
- Detects the Natro main window using its existing window title.
- Reads the first gather field and hive slot from `settings/nm_config.ini`.
- Shows how long the HUD has been open.

## Not connected yet
Live honey/hour, backpack percentage, buffs, planter timers, and macro session duration need a proper data bridge from Natro's running scripts. The current runtime counter is the HUD runtime, not the macro session time.
