
#Requires AutoHotkey v2.0
#SingleInstance Force

; ==========================================
; CLIPBOARD HISTORY CONFIGURATION
; ==========================================

MaxHistory := 50
ClipQueue := []
CurrentIndex := 0

IsCycling := false
ChooserGui := 0
ChooserLV := 0

OnClipboardChange(ClipChanged)

; ==========================================
; CAPTURE NEW COPIED TEXT
; ==========================================

ClipChanged(DataType, *) {
    global ClipQueue, MaxHistory, IsCycling

    ; Only capture text, never our own cycling operations.
    if (DataType != 1 || IsCycling)
        return

    copiedText := A_Clipboard

    copiedText := Trim(copiedText, "`r`n")

    if (copiedText = "")
        return

    ; Move duplicates to the newest position.
    Loop ClipQueue.Length {
        i := ClipQueue.Length - A_Index + 1

        if (ClipQueue[i] = copiedText) {
            ClipQueue.RemoveAt(i)
            break
        }
    }

    ; Store the new entry.
    ClipQueue.Push(copiedText)

    ; Maintain maximum history size.
    while (ClipQueue.Length > MaxHistory)
        ClipQueue.RemoveAt(1)
}

; ==========================================
; START CYCLING
; ==========================================

StartCycling(index) {
    global ClipQueue, CurrentIndex, IsCycling

    if (ClipQueue.Length = 0) {
        TrayTip("No clipboard history available.", "Clipboard Manager", 1)
        return
    }

    if (IsCycling)
        FinishCycling(true)

    index := Max(1, Min(index, ClipQueue.Length))

    CurrentIndex := index
    IsCycling := true

    PasteCurrentItem()
}

; ==========================================
; INSERT SELECTED TEXT
; ==========================================

PasteCurrentItem() {
    global ClipQueue, CurrentIndex, IsCycling

    if (!IsCycling || ClipQueue.Length = 0)
        return

    ; Insert text directly.
    ; Does NOT overwrite the Windows clipboard.
    SendText(ClipQueue[CurrentIndex])

    ShowCycleTip()
}

; ==========================================
; CYCLE THROUGH HISTORY
; ==========================================

ReplaceCurrentItem(direction) {
    global ClipQueue, CurrentIndex, IsCycling

    if (!IsCycling || ClipQueue.Length <= 1)
        return

    ; Undo previous insertion.
    Send("^z")
    Sleep(100)

    ; Move through history.
    if (direction > 0) {
        CurrentIndex := (CurrentIndex >= ClipQueue.Length)
            ? 1 : CurrentIndex + 1
    } else {
        CurrentIndex := (CurrentIndex <= 1)
            ? ClipQueue.Length : CurrentIndex - 1
    }

    PasteCurrentItem()
}

; ==========================================
; FINISH OR CANCEL CYCLING
; ==========================================

FinishCycling(confirm := true) {
    global IsCycling, CurrentIndex

    if (!IsCycling)
        return

    ; Undo current insertion if cancelled.
    if (!confirm) {
        Send("^z")
        Sleep(50)
    }

    IsCycling := false
    CurrentIndex := 0

    ToolTip()
}

; ==========================================
; CYCLE INFORMATION
; ==========================================

ShowCycleTip() {
    global ClipQueue, CurrentIndex

    preview := ClipQueue[CurrentIndex]

    preview := StrReplace(preview, "`r`n", " ")
    preview := StrReplace(preview, "`n", " ")
    preview := StrReplace(preview, "`r", " ")

    if (StrLen(preview) > 80)
        preview := SubStr(preview, 1, 77) . "..."

    ToolTip(
        "Clipboard " CurrentIndex "/" ClipQueue.Length
        "`n" preview
        "`nLeft / Right: Cycle"
        "`nEnter: Confirm | Esc: Cancel"
    )
}

; ==========================================
; CLEAR HISTORY
; ==========================================

ClearHistory(*) {
    global ClipQueue, IsCycling

    if (IsCycling)
        FinishCycling(false)

    ClipQueue := []

    TrayTip("Clipboard history cleared.", "Clipboard Manager", 1)
}

; ==========================================
; VISUAL CLIPBOARD HISTORY
; ==========================================

OpenChooser(*) {
    global ClipQueue, ChooserGui, ChooserLV, IsCycling

    if (ClipQueue.Length = 0) {
        TrayTip("No copied text available.", "Clipboard Manager", 1)
        return
    }

    if (IsCycling)
        FinishCycling(true)

    if (ChooserGui)
        ChooserGui.Destroy()

    ChooserGui := Gui("+AlwaysOnTop", "Clipboard History")

    ChooserLV := ChooserGui.Add(
        "ListView",
        "r15 w520 Grid",
        ["#", "Clipboard text"]
    )

    Loop ClipQueue.Length {
        i := A_Index

        preview := StrReplace(ClipQueue[i], "`r`n", " ")
        preview := StrReplace(preview, "`n", " ")
        preview := StrReplace(preview, "`r", " ")

        if (StrLen(preview) > 500)
            preview := SubStr(preview, 1, 497) . "..."

        ChooserLV.Add(, i, preview)
    }

    ChooserLV.ModifyCol(1, "Integer 40")
    ChooserLV.ModifyCol(2, 460)

    ChooseButton := ChooserGui.Add(
        "Button", "Default w120", "Paste"
    )

    CancelButton := ChooserGui.Add(
        "Button", "x+10 w120", "Cancel"
    )

    ChooseButton.OnEvent("Click", ChooseFromList)
    CancelButton.OnEvent("Click", CloseChooser)

    ChooserLV.OnEvent("DoubleClick", ChooseFromList)
    ChooserGui.OnEvent("Close", CloseChooser)

    ChooserGui.Show()
}

ChooseFromList(*) {
    global ChooserLV, ChooserGui, CurrentIndex

    if (!ChooserLV)
        return

    row := ChooserLV.GetNext(0)

    if (!row)
        return

    ChooserGui.Destroy()

    ChooserGui := 0
    ChooserLV := 0

    Sleep(50)

    StartCycling(row)
}

CloseChooser(*) {
    global ChooserGui, ChooserLV

    if (ChooserGui) {
        ChooserGui.Destroy()
        ChooserGui := 0
        ChooserLV := 0
    }
}

; ==========================================
; KEYBOARD SHORTCUTS
; ==========================================

; Alt + V: Oldest copied item
!v::StartCycling(1)

; Alt + Shift + V: Newest copied item
!+v::StartCycling(ClipQueue.Length)

; Ctrl + Alt + C: Open clipboard history
^!c::OpenChooser()

; Ctrl + Alt + X: Clear history
^!x::ClearHistory()

; ==========================================
; CYCLING CONTROLS
; ==========================================

#HotIf IsCycling

*Right::ReplaceCurrentItem(1)
*Left::ReplaceCurrentItem(-1)

Enter::FinishCycling(true)
~Tab::FinishCycling(true)

Esc::FinishCycling(false)
^z::FinishCycling(false)

#HotIf

; ==========================================
; SYSTEM TRAY
; ==========================================

A_TrayMenu.Delete()

A_TrayMenu.Add("Choose clipboard item...", OpenChooser)
A_TrayMenu.Add("Clear history", ClearHistory)
A_TrayMenu.Add()

A_TrayMenu.Add("Exit", (*) => ExitApp())

A_TrayMenu.Default := "Choose clipboard item..."
