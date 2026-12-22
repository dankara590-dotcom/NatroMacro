#Requires AutoHotkey v2.0
#SingleInstance Force
#NoTrayIcon

; Natro Macro companion HUD.
; Reads the existing Natro config; it does not modify macro settings.

SetWorkingDir A_ScriptDir "\\.."
configPath := A_WorkingDir "\\settings\\nm_config.ini"
hudStarted := A_TickCount

hud := Gui("+AlwaysOnTop -Resize -MaximizeBox", "Natro HUD")
hud.BackColor := "10141C"
hud.MarginX := 18
hud.MarginY := 16
hud.SetFont("s9 cAAB4C3", "Segoe UI")

hud.AddText("x18 y14 w250 h25 cF4B942 s16 Bold", "NATRO")
hud.AddText("x18 y40 w280 h18 c7C899D s8", "BEE SWARM  /  COMPANION HUD")
statusText := hud.AddText("x18 y72 w280 h24 cF4B942 s12 Bold", "CHECKING NATRO...")
hud.AddText("x18 y108 w280 h1 Background303846")

hud.AddText("x18 y124 w130 h18 c7C899D s8 Bold", "GATHER CONFIG")
fieldText := hud.AddText("x18 y146 w290 h22 cFFFFFF s11 Bold", "Field: —")
hiveText := hud.AddText("x18 y170 w290 h20 cAAB4C3 s9", "Hive slot: —")

hud.AddText("x18 y208 w280 h1 Background303846")
hud.AddText("x18 y224 w280 h18 c7C899D s8 Bold", "PLANTER TIMERS")
planterControls := []
Loop 3 {
    y := 250 + (A_Index - 1) * 86
    hud.AddText("x18 y" y " w190 h20 cFFFFFF s10 Bold", "SLOT " A_Index)
    planterControls.Push({
        name: hud.AddText("x18 y" (y+21) " w285 h18 cAAB4C3 s9", "Empty"),
        timer: hud.AddText("x18 y" (y+42) " w285 h20 cF4B942 s10 Bold", "—")
    })
    if (A_Index < 3)
        hud.AddText("x18 y" (y+69) " w280 h1 Background252D39")
}

hud.AddText("x18 y516 w280 h1 Background303846")
hud.AddText("x18 y532 w110 h16 c7C899D s8", "HUD RUNTIME")
runtimeText := hud.AddText("x18 y550 w200 h25 cFFFFFF s14 Bold", "00:00:00")
refreshText := hud.AddText("x18 y584 w280 h18 c657286 s8", "Reading Natro settings • refreshes every 2 sec")

closeBtn := hud.AddText("x284 y14 w24 h24 c7C899D s14 Center", "×")
closeBtn.OnEvent("Click", (*) => ExitApp())
hud.Show("w316 h620")

SetTimer(RefreshHud, 2000)
RefreshHud()

RefreshHud() {
    global configPath, hudStarted, statusText, fieldText, hiveText
    global runtimeText, planterControls

    if !FileExist(configPath) {
        statusText.Text := "CONFIG NOT FOUND"
        statusText.SetFont("cF4B942")
        fieldText.Text := "Field: —"
        hiveText.Text := "Hive slot: —"
        for slot in planterControls {
            slot.name.Text := "Natro settings unavailable"
            slot.timer.Text := "—"
        }
    } else {
        field := IniRead(configPath, "Gather", "FieldName1", "Not configured")
        hive := IniRead(configPath, "Settings", "HiveSlot", "—")
        fieldText.Text := "Field: " field
        hiveText.Text := "Hive slot: " hive

        if WinExist("natro_macro ahk_class AutoHotkey") {
            statusText.Text := "●  NATRO WINDOW DETECTED"
            statusText.SetFont("c55D98A")
        } else {
            statusText.Text := "○  WAITING FOR NATRO"
            statusText.SetFont("cF4B942")
        }

        Loop 3 {
            i := A_Index
            name := IniRead(configPath, "Planters", "PlanterName" i, "None")
            fieldName := IniRead(configPath, "Planters", "PlanterField" i, "None")
            harvestAt := IniRead(configPath, "Planters", "PlanterHarvestTime" i, "0")
            slot := planterControls[i]

            if (name = "None" || name = "") {
                slot.name.Text := "Empty slot"
                slot.timer.Text := "No planter configured"
                slot.timer.SetFont("c657286")
                continue
            }

            slot.name.Text := StrReplace(name, "Planter", " Planter") "  •  " fieldName
            try remaining := Integer(harvestAt) - UnixNow()
            catch
                remaining := 0

            if (remaining <= 0) {
                slot.timer.Text := "Ready to harvest"
                slot.timer.SetFont("c55D98A")
            } else {
                slot.timer.Text := "Harvest in  " FormatDuration(remaining)
                slot.timer.SetFont("cF4B942")
            }
        }
    }

    elapsed := Floor((A_TickCount - hudStarted) / 1000)
    runtimeText.Text := FormatDuration(elapsed)
}

UnixNow() {
    return DateDiff("19700101000000", A_NowUTC, "Seconds")
}

FormatDuration(seconds) {
    seconds := Max(0, Floor(seconds))
    hours := Floor(seconds / 3600)
    minutes := Mod(Floor(seconds / 60), 60)
    secs := Mod(seconds, 60)
    return Format("{:02}:{:02}:{:02}", hours, minutes, secs)
}
