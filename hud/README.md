# Natro HUD

A standalone AutoHotkey v2 companion dashboard for Natro Macro.

## Run

1. Keep the `hud` folder inside the Natro Macro directory.
2. Start Natro Macro normally.
3. Run `hud/HUD.ahk` with AutoHotkey v2.

## Dashboard

- Dark dashboard layout with macro status and current gather field / hive slot.
- Honey per hour and session honey read from the existing `[Status]` values in `settings/nm_config.ini`.
- Three planter cards read the real `PlanterNameN`, `PlanterFieldN`, and `PlanterHarvestTimeN` keys from the `[Planters]` section.
- Planter countdowns, ready state, and empty slots.
- HUD runtime and automatic refresh every two seconds.
- Read-only: the HUD does not change Natro settings.

## Prototype limitations

This is a visual and config-reading prototype. Honey values depend on Natro updating its status entries. Backpack percentage, live buffs, honey graph, and true macro session timer are not integrated yet. The HUD has not been tested on the user's PC; verify it with AutoHotkey v2 and report any error dialog or screenshot.
