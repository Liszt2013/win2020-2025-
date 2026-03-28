@echo off
echo 正在修复 PyCharm 许可证文件权限...

:: 停止 PyCharm 进程
taskkill /f /im pycharm64.exe 2>nul
taskkill /f /im pycharm.exe 2>nul

:: 等待进程完全停止
timeout /t 2 /nobreak >nul

:: 设置文件权限
echo 设置 pycharm.key 文件权限...
icacls "C:\Users\hq\AppData\Roaming\JetBrains\PyCharm2025.3\pycharm.key" /grant "%USERNAME%:F" /T
icacls "C:\Users\hq\AppData\Roaming\JetBrains\PyCharm2025.3\pycharm.key" /grant "Everyone:F" /T

:: 移除只读属性
echo 移除只读属性...
attrib -R "C:\Users\hq\AppData\Roaming\JetBrains\PyCharm2025.3\pycharm.key"
attrib -H "C:\Users\hq\AppData\Roaming\JetBrains\PyCharm2025.3\pycharm.key"

:: 设置整个文件夹权限
echo 设置整个 PyCharm2025.3 文件夹权限...
icacls "C:\Users\hq\AppData\Roaming\JetBrains\PyCharm2025.3" /grant "%USERNAME%:F" /T
icacls "C:\Users\hq\AppData\Roaming\JetBrains\PyCharm2025.3" /grant "Everyone:F" /T

echo 权限修复完成！
echo 现在可以启动 PyCharm 了。
pause