#Requires AutoHotkey v2.0
#SingleInstance Force
#NoTrayIcon

; Natro Macro companion HUD — visual dashboard prototype.
; Reads existing config/status values only. It never writes to Natro settings.

SetWorkingDir A_ScriptDir "\.."
DetectHiddenWindows True
configPath := A_WorkingDir "\settings\nm_config.ini"
hudStarted := A_TickCount

hud := Gui("+AlwaysOnTop -Resize -MaximizeBox", "NATRO // HUD")
hud.BackColor := "0D1119"
hud.MarginX := 0
hud.MarginY := 0
hud.SetFont("s9 cE8EDF5", "Segoe UI")

; ── Header ──────────────────────────────────────────────────────────────
hud.AddText("x20 y17 w230 h32 cF4B942 s20 Bold", "NATRO")
hud.AddText("x119 y27 w220 h18 c7F8DA3 s8", "BEE SWARM  /  COMPANION HUD")
closeBtn := hud.AddText("x394 y18 w28 h26 c8793A7 s17 Center", "×")
closeBtn.OnEvent("Click", (*) => ExitApp())
hud.AddText("x20 y57 w400 h1 Background293343", "")

statusDot := hud.AddText("x21 y73 w10 h20 cF4B942 s13 Bold", "●")
statusText := hud.AddText("x39 y75 w245 h20 cF4B942 s10 Bold", "WAITING FOR NATRO")
hud.AddText("x300 y76 w120 h18 c75839A s8 Right", "HUD  /  LIVE VIEW")

; ── Current macro setup ─────────────────────────────────────────────────
SectionTitle(20, 112, "CURRENT SETUP", "01")
Card(20, 139, 400, 74)
hud.AddText("x36 y151 w90 h15 c75839A s8 Bold", "GATHER FIELD")
fieldText := hud.AddText("x36 y171 w225 h27 cF2F5FA s14 Bold", "—")
hud.AddText("x286 y151 w110 h15 c75839A s8 Bold", "HIVE SLOT")
hiveText := hud.AddText("x286 y171 w110 h27 cF4B942 s14 Bold", "—")

; ── Performance cards ───────────────────────────────────────────────────
SectionTitle(20, 235, "SESSION SNAPSHOT", "02")
Card(20, 262, 193, 91)
Card(227, 262, 193, 91)
hud.AddText("x36 y276 w160 h16 c75839A s8 Bold", "HONEY / HOUR")
honeyText := hud.AddText("x36 y298 w165 h32 cF4B942 s19 Bold", "—")
hud.AddText("x243 y276 w160 h16 c75839A s8 Bold", "SESSION HONEY")
sessionHoneyText := hud.AddText("x243 y298 w165 h32 cF2F5FA s19 Bold", "—")

Card(20, 365, 193, 76)
Card(227, 365, 193, 76)
hud.AddText("x36 y377 w160 h15 c75839A s8 Bold", "HUD RUNTIME")
runtimeText := hud.AddText("x36 y397 w165 h27 cF2F5FA s15 Bold", "00:00:00")
hud.AddText("x243 y377 w160 h15 c75839A s8 Bold", "MACRO STATUS")
macroStateText := hud.AddText("x243 y398 w165 h24 c55D98A s12 Bold", "Checking…")

; ── Planters ────────────────────────────────────────────────────────────
SectionTitle(20, 465, "PLANTER TRACKER", "03")
planterControls := []
Loop 3 {
    i := A_Index
    y := 492 + (i - 1) * 82
    Card(20, y, 400, 70)
    hud.AddText("x36 y" (y + 13) " w48 h15 cF4B942 s8 Bold", "SLOT 0" i)
    nameCtrl := hud.AddText("x91 y" (y + 11) " w205 h20 cF2F5FA s10 Bold", "Empty slot")
    fieldCtrl := hud.AddText("x91 y" (y + 34) " w205 h17 c75839A s8", "No field assigned")
    timerCtrl := hud.AddText("x300 y" (y + 23) " w104 h22 c75839A s10 Bold Right", "—")
    planterControls.Push({name: nameCtrl, field: fieldCtrl, timer: timerCtrl})
}

; ── Footer / next integration ───────────────────────────────────────────
hud.AddText("x20 y751 w400 h1 Background293343", "")
hud.AddText("x20 y765 w270 h18 c75839A s8", "AUTO REFRESH  •  EVERY 2 SECONDS")
hud.AddText("x300 y765 w120 h18 cF4B942 s8 Right", "HUD PROTOTYPE")

hud.Show("w440 h798")
SetTimer(RefreshHud, 2000)
RefreshHud()

SectionTitle(x, y, label, number) {
    global hud
    hud.AddText("x" x " y" y " w30 h18 cF4B942 s8 Bold", number)
    hud.AddText("x" (x + 34) " y" y " w340 h18 cAAB5C5 s9 Bold", label)
}

Card(x, y, w, h) {
    global hud
    hud.AddText("x" x " y" y " w" w " h" h " Background171F2B", "")
    hud.AddText("x" x " y" y " w" w " h1 Background293343", "")
}

RefreshHud() {
    global configPath, hudStarted, statusText, statusDot, fieldText, hiveText
    global honeyText, sessionHoneyText, runtimeText, macroStateText, planterControls

    if !FileExist(configPath) {
        statusText.Text := "CONFIG NOT FOUND"
        statusText.SetFont("cF4B942")
        statusDot.SetFont("cF4B942")
        fieldText.Text := "—"
        hiveText.Text := "—"
        honeyText.Text := "—"
        sessionHoneyText.Text := "—"
        macroStateText.Text := "Config unavailable"
        macroStateText.SetFont("cF4B942")
        for slot in planterControls {
            slot.name.Text := "Natro settings unavailable"
            slot.field.Text := "Check settings\nm_config.ini"
            slot.timer.Text := "—"
        }
    } else {
        try {
            field := IniRead(configPath, "Gather", "FieldName1", "Not configured")
            hive := IniRead(configPath, "Settings", "HiveSlot", "—")
            honeyAverage := IniRead(configPath, "Status", "HoneyAverage", "—")
            sessionHoney := IniRead(configPath, "Status", "SessionTotalHoney", "—")

            fieldText.Text := field
            hiveText.Text := hive
            honeyText.Text := (honeyAverage = "" || honeyAverage = "0") ? "—" : honeyAverage
            sessionHoneyText.Text := (sessionHoney = "" || sessionHoney = "0") ? "—" : sessionHoney

            if WinExist("natro_macro ahk_class AutoHotkey") {
                statusText.Text := "NATRO PROCESS DETECTED"
                statusText.SetFont("c55D98A")
                statusDot.SetFont("c55D98A")
                macroStateText.Text := "Running"
                macroStateText.SetFont("c55D98A")
            } else {
                statusText.Text := "WAITING FOR NATRO"
                statusText.SetFont("cF4B942")
                statusDot.SetFont("cF4B942")
                macroStateText.Text := "Not detected"
                macroStateText.SetFont("cF4B942")
            }

            Loop 3 {
                i := A_Index
                name := IniRead(configPath, "Planters", "PlanterName" i, "None")
                fieldName := IniRead(configPath, "Planters", "PlanterField" i, "None")
                harvestAt := IniRead(configPath, "Planters", "PlanterHarvestTime" i, "2147483647")
                slot := planterControls[i]

                if (name = "None" || name = "") {
                    slot.name.Text := "Empty slot"
                    slot.field.Text := "No planter assigned"
                    slot.timer.Text := "EMPTY"
                    slot.timer.SetFont("c75839A")
                    continue
                }

                displayName := StrReplace(name, "Planter", " Planter")
                slot.name.Text := displayName
                slot.field.Text := fieldName
                try remaining := Integer(harvestAt) - UnixNow()
                catch
                    remaining := 0

                if (Integer(harvestAt) >= 2147483647 || Integer(harvestAt) > UnixNow() + 31536000) {
                    slot.timer.Text := "NO TIMER"
                    slot.timer.SetFont("c75839A")
                } else if (remaining <= 0) {
                    slot.timer.Text := "READY"
                    slot.timer.SetFont("c55D98A")
                } else {
                    slot.timer.Text := FormatDuration(remaining)
                    slot.timer.SetFont("cF4B942")
                }
            }
        } catch {
            statusText.Text := "CONFIG READ ERROR"
            macroStateText.Text := "Check config"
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
