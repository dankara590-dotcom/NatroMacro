#Requires AutoHotkey v2.0
#SingleInstance Force
#NoTrayIcon

; Natro HUD - first standalone overlay prototype.
; Reads only public Natro configuration values. Live honey/stat data will be
; connected through a dedicated bridge in a later iteration.

SetWorkingDir A_ScriptDir "\.."
configPath := A_WorkingDir "\settings\nm_config.ini"
startedAt := A_TickCount

hud := Gui("+AlwaysOnTop -Resize -MaximizeBox", "Natro HUD")
hud.BackColor := "11151D"
hud.MarginX := 18
hud.MarginY := 16
hud.SetFont("s9 cAAB4C3", "Segoe UI")

hud.AddText("x18 y14 w280 h24 cFFFFFF s15 Bold", "NATRO HUD")
hud.AddText("x18 y40 w280 h18 c6F7D91", "BEE SWARM  /  SESSION OVERLAY")
hud.AddText("x18 y72 w110 h16 c7F8DA3", "MACRO STATUS")
statusText := hud.AddText("x18 y92 w260 h28 cF2B84B s13 Bold", "CHECKING...")
hud.AddText("x18 y136 w120 h16 c7F8DA3", "CURRENT FIELD")
fieldText := hud.AddText("x18 y156 w260 h24 cFFFFFF s12 Bold", "Not configured")
hud.AddText("x18 y198 w120 h16 c7F8DA3", "HIVE SLOT")
hiveText := hud.AddText("x18 y218 w260 h24 cFFFFFF s12 Bold", "—")
hud.AddText("x18 y260 w120 h16 c7F8DA3", "HUD RUNTIME")
runtimeText := hud.AddText("x18 y280 w260 h30 cFFFFFF s17 Bold", "00:00:00")
hud.AddText("x18 y326 w260 h1 Background303846")
hud.AddText("x18 y340 w260 h32 c718096", "Live honey and session statistics are not connected yet.")
hud.AddText("x18 y374 w260 h18 c718096", "This is the first UI prototype.")

closeBtn := hud.AddText("x260 y14 w24 h24 c718096 s13 Center", "×")
closeBtn.OnEvent("Click", (*) => ExitApp())
hud.Show("w296 h414")

SetTimer(RefreshHud, 1000)
RefreshHud()

RefreshHud() {
    global configPath, startedAt, statusText, fieldText, hiveText, runtimeText

    if !FileExist(configPath) {
        fieldText.Text := "Config not found"
        hiveText.Text := "—"
    } else {
        fieldText.Text := IniRead(configPath, "Gather", "FieldName1", "Not configured")
        hiveText.Text := IniRead(configPath, "Settings", "HiveSlot", "—")
    }

    if WinExist("natro_macro ahk_class AutoHotkey") {
        statusText.Text := "NATRO DETECTED"
        statusText.SetFont("c55D98A")
    } else {
        statusText.Text := "WAITING FOR NATRO"
        statusText.SetFont("cF2B84B")
    }

    elapsed := Floor((A_TickCount - startedAt) / 1000)
    hours := Floor(elapsed / 3600)
    minutes := Mod(Floor(elapsed / 60), 60)
    seconds := Mod(elapsed, 60)
    runtimeText.Text := Format("{:02}:{:02}:{:02}", hours, minutes, seconds)
}
