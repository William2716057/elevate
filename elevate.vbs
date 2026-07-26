Dim objShell, objFSO
Set objShell = CreateObject("Shell.Application")
Set objFSO = CreateObject("Scripting.FileSystemObject")

If Not IsAdmin() Then
    ' Re-launch this script with elevated privileges
    objShell.ShellExecute "wscript.exe", """" & WScript.ScriptFullName & """", "", "runas", 1
    WScript.Quit
Else
    MsgBox "Script is now running with administrator privileges.", vbInformation, "Admin Check"
    ' Put your admin-level code here
End If

Function IsAdmin()
    On Error Resume Next
    Dim objNetwork, testKey
    Set objNetwork = CreateObject("WScript.Shell")
    ' Try writing to a location that requires admin rights
    testKey = objNetwork.RegRead("HKEY_USERS\S-1-5-19\Environment\TEMP")
    IsAdmin = (Err.Number = 0)
    On Error Goto 0
End Function