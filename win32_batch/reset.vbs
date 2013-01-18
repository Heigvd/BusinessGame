Set WshShell = WScript.CreateObject("WScript.Shell")

path = WshShell.CurrentDirectory

path = path & "\serious-game"

WshShell.CurrentDirectory = path
WshShell.Run ("rake db:migrate VERSION=0")
WshShell.Run ("rake db:migrate")

MsgBox("Database upgrade done")