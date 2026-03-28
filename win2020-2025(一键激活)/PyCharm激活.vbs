Set oShell = CreateObject("WScript.Shell")
Set oEnv = oShell.Environment("USER")
Set oFS = CreateObject("Scripting.FileSystemObject")

software = "PyCharm"
javaagentFile = "pycharm64.exe.vmoptions"
javaagentkey = "pycharm.key"

Dim scriptPath, systemUser
scriptPath = oFS.GetFile(Wscript.ScriptFullName).ParentFolder.Path
systemUser = oShell.ExpandEnvironmentStrings("%APPDATA%")

' 停止 PyCharm 进程
StopPyCharmProcesses

jetPath = systemUser & "\JetBrains\"
if oFS.folderExists(jetPath) Then
    
Else
    MsgBox "Please launch your " & software & " first!"
    wscript.quit
End If

jetRiderCrackPath = systemUser & "\" & software

if oFS.folderExists(jetRiderCrackPath) Then
    oFS.deleteFolder jetRiderCrackPath, True 
End If

oFS.createFolder jetRiderCrackPath

oFS.createFolder jetRiderCrackPath & "\config\"
scriptPathConfig = scriptPath & "\config\"
if oFS.folderExists(scriptPathConfig) Then
    oFS.CopyFile scriptPathConfig & "*", jetRiderCrackPath & "\config\"
Else
    MsgBox "Pls unzip your crack package at all!"
    wscript.quit
End If

oFS.createFolder jetRiderCrackPath & "\plugins\"
scriptPathPlugins = scriptPath & "\plugins\"
if oFS.folderExists(scriptPathPlugins) Then
    oFS.CopyFile scriptPathPlugins & "*", jetRiderCrackPath & "\plugins\"
Else
    MsgBox "Pls unzip your crack package at all!"
    wscript.quit
End If

oFS.CopyFile scriptPath & "\active-agt.jar", jetRiderCrackPath & "\"

Exist = 0
Set allVersions = oFS.GetFolder(jetPath)
Set folders = allVersions.SubFolders
For Each folder in folders
    pos = InStr(folder.name, software) 
    If pos <> 0 Then
        Exist = pos
        ' 修复文件夹权限
        FixFolderPermissions folder.path
        
        oFS.CopyFile scriptPath & "\" & javaagentFile, folder.path & "\", True
        oFS.CopyFile scriptPath & "\" & javaagentkey, folder.path & "\", True
        
        ' 修复许可证文件权限
        FixFilePermissions folder.path & "\" & javaagentkey
        
        versionPath = folder.path & "\" & javaagentFile
        ProcessVmOptions versionPath
    End If    
Next

Sub ProcessVmOptions(ByVal file)
    Dim sLine, sNewContent, bMatch
    Set re = CreateObject("VBScript.RegExp")
    re.Pattern = "(-javaagent:|--add-opens=java\.base/jdk\.internal\.org\.objectweb\.asm)"
    re.IgnoreCase = True
    re.Global = True
    
    Set oFile = oFS.OpenTextFile(file, 1, 0)

    sNewContent = ""
    Do Until oFile.AtEndOfStream
        sLine = oFile.ReadLine
        bMatch = re.Test(sLine)
        If Not bMatch Then
            sNewContent = sNewContent & sLine & vbLf
        End If
    Loop
    oFile.Close

    sNewContent = sNewContent & "--add-opens=java.base/jdk.internal.org.objectweb.asm=ALL-UNNAMED" & vbcrlf & "--add-opens=java.base/jdk.internal.org.objectweb.asm.tree=ALL-UNNAMED" & vbcrlf & "-javaagent:" & jetRiderCrackPath & "\active-agt.jar"
    Set oFile = oFS.OpenTextFile(file, 2, 0)
    oFile.Write sNewContent
    oFile.Close
End Sub

If Exist <> 0 Then
    MsgBox "Success!!! Now you can enjoy " & software & " to 2099"
Else 
    MsgBox "Please launch your " & software & " first! Then execute vbscript!!!"
End If

' 停止 PyCharm 进程的函数
Sub StopPyCharmProcesses()
    On Error Resume Next
    oShell.Run "taskkill /f /im pycharm64.exe", 0, True
    oShell.Run "taskkill /f /im pycharm.exe", 0, True
    WScript.Sleep 2000  ' 等待2秒确保进程完全停止
    On Error Goto 0
End Sub

' 修复文件夹权限的函数
Sub FixFolderPermissions(folderPath)
    On Error Resume Next
    Dim userName
    userName = oShell.ExpandEnvironmentStrings("%USERNAME%")
    
    ' 设置文件夹权限
    oShell.Run "icacls """ & folderPath & """ /grant """ & userName & ":F"" /T", 0, True
    oShell.Run "icacls """ & folderPath & """ /grant ""Everyone:F"" /T", 0, True
    On Error Goto 0
End Sub

' 修复文件权限的函数
Sub FixFilePermissions(filePath)
    On Error Resume Next
    Dim userName
    userName = oShell.ExpandEnvironmentStrings("%USERNAME%")
    
    ' 移除只读和隐藏属性
    oShell.Run "attrib -R -H """ & filePath & """", 0, True
    
    ' 设置文件权限
    oShell.Run "icacls """ & filePath & """ /grant """ & userName & ":F"" /T", 0, True
    oShell.Run "icacls """ & filePath & """ /grant ""Everyone:F"" /T", 0, True
    On Error Goto 0
End Sub