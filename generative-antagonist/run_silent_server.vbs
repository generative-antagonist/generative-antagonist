'===========================================================
' run_silent_server.vbs
' Launches a hidden Python HTTP server serving this folder.
' Use case: run this script to start local HTML tools (e.g., Image Cropper, Text Cleaner).
' Port 8000 is used by default; change it below if that port is already occupied.
' To stop the server, close the Python process manually (for example, in Task Manager).
' Requires: Python 3.8 or newer installed and added to system PATH.
'===========================================================

Option Explicit

Dim fso, baseDir, WshShell, pythonCmd
Set fso = CreateObject("Scripting.FileSystemObject")
Set WshShell = CreateObject("WScript.Shell")

' Folder this script resides in
baseDir = fso.GetParentFolderName(WScript.ScriptFullName)
If Right(baseDir, 1) = "\" Then baseDir = Left(baseDir, Len(baseDir) - 1)

' Python command to start a simple local web server
pythonCmd = "python -m http.server 8000 -b 127.0.0.1 --directory """ & baseDir & """"

' Try to launch invisibly
' Args: (commandToRun, windowMode[0=hidden], waitForEnd[False=run in background])
On Error Resume Next
WshShell.Run pythonCmd, 0, False

' Check failure
If Err.Number <> 0 Then
  MsgBox "Python was not found. Please install Python and make sure it is added to your system PATH.", _
         vbExclamation, "Python Not Found"
End If

On Error GoTo 0