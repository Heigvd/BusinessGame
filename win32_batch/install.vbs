Set WshShell = WScript.CreateObject("WScript.Shell")

path = WshShell.CurrentDirectory

path = path & "\serious-game"

WshShell.CurrentDirectory = path
WshShell.Run ("bundle")
WshShell.Run ("rake db:migrate")
