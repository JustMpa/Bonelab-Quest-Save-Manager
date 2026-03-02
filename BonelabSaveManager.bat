@echo off
title BONELAB Quest Save Manager V1
color 0B

:: --- DEVICE SELECTION & SHORTCUT LOGIC ---
if exist "%USERPROFILE%\Desktop\Bonelab Manager.lnk" goto skip_shortcut

cls
echo ===================================================
echo       SELECT YOUR DEVICE FOR SHORTCUT ICON
echo ===================================================
echo [1] Quest 2
echo [2] Quest 3
echo [3] Quest 3S
echo ===================================================
set /p device="Choose your device (1-3): "

set "SCRIPT_PATH=%~f0"
set "SHORTCUT_NAME=Bonelab Manager.lnk"
set "DESKTOP_PATH=%USERPROFILE%\Desktop"
set "CURRENT_DIR=%~dp0"

:: Set icon based on selection and point to the "Icons" folder
if "%device%"=="1" set "ICON_FILE=Quest-2-1.ico"
if "%device%"=="2" set "ICON_FILE=Quest-3-1.ico"
if "%device%"=="3" set "ICON_FILE=Quest-3s-1.ico"
if not defined ICON_FILE set "ICON_FILE=Quest-2-1.ico"

:: New path pointing to the Icons subfolder
set "ICON_PATH=%CURRENT_DIR%Icons\%ICON_FILE%"

echo [System] Creating desktop shortcut using icon from Icons folder...
powershell -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut('%DESKTOP_PATH%\%SHORTCUT_NAME%'); $s.TargetPath='%SCRIPT_PATH%'; if(Test-Path '%ICON_PATH%'){$s.IconLocation='%ICON_PATH%'}; $s.Save()"

:skip_shortcut
:: Quest BONELAB Save Path
set "QUEST_PATH=/sdcard/Android/data/com.StressLevelZero.BONELAB/files/Saves/"

:menu
cls
echo ===================================================
echo       BONELAB QUEST SAVE MANAGER (V1)
echo ===================================================
echo [1] Load 100%% Save (From 100_save Folder)
echo [2] Load Story Mode (From story_save Folder)
echo [3] BACKUP 100%% Save (Quest to PC)
echo [4] BACKUP Story Mode (Quest to PC)
echo [5] RESTORE 100%% BACKUP (From Backups)
echo [6] RESTORE Story BACKUP (From Backups)
echo [7] Exit
echo ===================================================
set /p secim="Selection (1-7): "

if "%secim%"=="1" goto load100
if "%secim%"=="2" goto loadStory
if "%secim%"=="3" goto backup100
if "%secim%"=="4" goto backupStory
if "%secim%"=="5" goto restoreBackup100
if "%secim%"=="6" goto restoreBackupStory
if "%secim%"=="7" exit
goto menu

:load100
cls
echo [Process] Loading 100%% Save...
adb shell "rm -rf %QUEST_PATH%*"
adb shell "mkdir -p %QUEST_PATH%"
adb push "100_save/." "%QUEST_PATH%"
pause
goto menu

:loadStory
cls
echo [Process] Loading Story Mode...
adb shell "rm -rf %QUEST_PATH%*"
adb shell "mkdir -p %QUEST_PATH%"
adb push "story_save/." "%QUEST_PATH%"
pause
goto menu

:backup100
cls
if not exist "Backups\100_Backup_Taken" mkdir "Backups\100_Backup_Taken"
echo [Process] Copying 100%% save from Quest to PC...
adb pull "%QUEST_PATH%." "Backups\100_Backup_Taken"
echo Finished!
pause
goto menu

:backupStory
cls
if not exist "Backups\Story_Backup_Taken" mkdir "Backups\Story_Backup_Taken"
echo [Process] Copying Story save from Quest to PC...
adb pull "%QUEST_PATH%." "Backups\Story_Backup_Taken"
echo Finished!
pause
goto menu

:restoreBackup100
cls
echo [Process] Restoring 100%% Backup to Quest...
if not exist "Backups\100_Backup_Taken" (
    echo ERROR: Backup folder 'Backups\100_Backup_Taken' not found!
    pause
    goto menu
)
adb shell "rm -rf %QUEST_PATH%*"
adb shell "mkdir -p %QUEST_PATH%"
adb push "Backups\100_Backup_Taken/." "%QUEST_PATH%"
echo Completed!
pause
goto menu

:restoreBackupStory
cls
echo [Process] Restoring Story Backup to Quest...
if not exist "Backups\Story_Backup_Taken" (
    echo ERROR: Backup folder 'Backups\Story_Backup_Taken' not found!
    pause
    goto menu
)
adb shell "rm -rf %QUEST_PATH%*"
adb shell "mkdir -p %QUEST_PATH%"
adb push "Backups\Story_Backup_Taken/." "%QUEST_PATH%"
echo Completed!
pause
goto menu