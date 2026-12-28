@echo off

choice /C YN /M "This will stop Rookie and remove its local settings/cache. Continue"
if errorlevel 2 exit /b 0

echo Killing AndroidSideloader processes...
taskkill /F /FI "IMAGENAME eq AndroidSideloader*" /T

echo Stopping only the ADB process shipped with this installation...
set "ROOKIE_ADB_PATH=%~dp0platform-tools\adb.exe"
powershell.exe -NoProfile -NonInteractive -Command "Get-CimInstance Win32_Process | Where-Object { $_.Name -ieq 'adb.exe' -and $_.ExecutablePath -and [IO.Path]::GetFullPath($_.ExecutablePath) -ieq [IO.Path]::GetFullPath($env:ROOKIE_ADB_PATH) } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force }"
set "ROOKIE_ADB_PATH="


set "folderPath=%userprofile%\AppData\Local\Rookie.WTF\"
echo Deleting contents of %folderPath%...
for /D %%i in ("%folderPath%\*") do (
    rd /s /q "%%i"
)
del /q "%folderPath%\*.*"


set "folderPath=%userprofile%\AppData\Local\Rookie.AndroidSideloader\"
echo Deleting contents of %folderPath%...
for /D %%i in ("%folderPath%\*") do (
    rd /s /q "%%i"
)
del /q "%folderPath%\*.*"

echo Cleanup complete.
pause
