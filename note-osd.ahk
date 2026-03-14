#Requires AutoHotkey v2.0
#SingleInstance Force
Persistent(true)

textFile := A_ScriptDir "\text.txt"
if !FileExist(textFile) {
    MsgBox "Create text.txt file next to the script!"
    ExitApp
}

CustomColor := "010101"
global OverlayHwnd, OverlayGui
dragActive := false

CreateOverlay() {
    global OverlayHwnd, OverlayGui
    TextContent := AutoReadFile(textFile)

    Gui("+LastFound +AlwaysOnTop").Show("x0 y0 w1 h1 NA")

    OverlayGui := Gui("-Caption +AlwaysOnTop +ToolWindow")
    OverlayGui.BackColor := CustomColor
    OverlayGui.SetFont("s14 Bold cWhite", "Arial")
    OverlayGui.Add("Text", "w700", TextContent)
    OverlayGui.Show("x100 y100 NA")

    OverlayHwnd := OverlayGui.Hwnd
    WinSetTransColor(CustomColor, "ahk_id " OverlayHwnd)
    WinSetExStyle("+0x20", "ahk_id " OverlayHwnd)
}

CreateOverlay()

F1:: WinMove 100, 100, , , "ahk_id " OverlayHwnd
F2:: {
    static alpha := 255
    alpha := Mod(alpha + 30, 256)
    WinSetTransparent alpha, "ahk_id " OverlayHwnd
}
F4:: {
    static hidden := false
    hidden := !hidden
    if hidden
        WinHide "ahk_id " OverlayHwnd
    else
        WinShow "ahk_id " OverlayHwnd
}
F5:: CreateOverlay()

; === DRAG MODE TOGGLE ===
F3:: {
    global dragActive
    dragActive := !dragActive
    if dragActive {
        WinSetAlwaysOnTop 1, "ahk_id " OverlayHwnd
        WinSetExStyle("-0x20", "ahk_id " OverlayHwnd)
        ToolTip "🔧 DRAG ON (F3 OFF)", 10, 10
    } else {
        WinSetExStyle("+0x20", "ahk_id " OverlayHwnd)
        ToolTip "👻 NORMAL", 10, 10
    }
    SetTimer () => ToolTip(), -2000
}

; === DRAG WITH MOUSE ===
#HotIf dragActive
LButton:: {
    MouseGetPos(,, &winId)
    if (winId != OverlayHwnd)
        return

    MouseGetPos(&startX, &startY)
    WinGetPos(&winX, &winY, , , "ahk_id " OverlayHwnd)

    while GetKeyState("LButton", "P") {
        MouseGetPos(&curX, &curY)
        deltaX := curX - startX
        deltaY := curY - startY
        WinMove(winX + deltaX, winY + deltaY, , , "ahk_id " OverlayHwnd)
    }
}
#HotIf

^F12:: ExitApp

AutoReadFile(filepath) {
    f := FileOpen(filepath, "r", "CP0")
    b1 := f.ReadUChar()
    b2 := f.ReadUChar()
    b3 := f.ReadUChar()
    f.Close()

    if (b1 = 0xEF && b2 = 0xBB && b3 = 0xBF) {
        f := FileOpen(filepath, "r", "UTF-8")
        content := f.Read()
        f.Close()
        return content
    }
    if (b1 = 0xFF && b2 = 0xFE) {
        f := FileOpen(filepath, "r", "UTF-16")
        content := f.Read()
        f.Close()
        return content
    }

    f := FileOpen(filepath, "r", "UTF-8")
    content := f.Read()
    f.Close()
    if !InStr(content, Chr(0xFFFD))
        return content

    f := FileOpen(filepath, "r", "CP1251")
    content := f.Read()
    f.Close()
    return content
}