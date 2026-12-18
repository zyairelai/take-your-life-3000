#NoTrayIcon
!w::Send !{F4}
^!f::Run, C:\Windows\explorer.exe
^!g::Run, C:\Program Files\Google\Chrome\Application\chrome.exe
^!t::Run, C:\Users\zhenyean\AppData\Local\Microsoft\WindowsApps\wt.exe

^!h::
    RegRead, HiddenFiles_Status, HKEY_CURRENT_USER, Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced, Hidden
    if (HiddenFiles_Status = 2)
        RegWrite, REG_DWORD, HKEY_CURRENT_USER, Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced, Hidden, 1
    else
        RegWrite, REG_DWORD, HKEY_CURRENT_USER, Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced, Hidden, 2
    
    ; Refresh open File Explorer windows immediately
    For window in ComObjCreate("Shell.Application").Windows
        window.Refresh()
return

#IfWinActive ahk_class CabinetWClass
^+q::
    hwnd := WinActive("A")
    ControlGet, activeTab, Hwnd,, ShellTabWindowClass1, ahk_id %hwnd%

    for window in ComObjCreate("Shell.Application").Windows {
        if (window.HWND != hwnd)
            continue

        ; Match the visible tab: ask the window for its IShellBrowser handle
        sb := ComObjQuery(window, "{4C96BE40-915C-11CF-99D3-00AA004AE837}"
                                , "{000214E2-0000-0000-C000-000000000046}")
        if !sb
            continue
        DllCall(NumGet(NumGet(sb+0) + 3*A_PtrSize), "Ptr", sb, "Ptr*", thisTab)
        ObjRelease(sb)
        if (thisTab != activeTab)
            continue

        doc := window.Document
        if InStr(doc.GroupBy, "ItemTypeText") {
            ; Turn off: no grouping, back to sort by Name ascending
            doc.GroupBy := "System.Null"
            doc.SortColumns := "prop:+System.ItemNameDisplay;"
        } else {
            ; Turn on: group by Type, sort by Type ascending
            doc.GroupBy := "System.ItemTypeText"
            doc.SortColumns := "prop:+System.ItemTypeText;"
        }
        break
    }
return
#IfWinActive
