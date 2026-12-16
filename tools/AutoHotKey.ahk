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
