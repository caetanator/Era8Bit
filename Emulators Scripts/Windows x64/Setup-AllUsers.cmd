@ECHO OFF
ECHO Please, run this script as an "Administrator"
IF "%OS%"=="Windows_NT" SET CUR_PATH=%~dp0
IF NOT "%OS%"=="Windows_NT" SET CUR_PATH=..
CD %CUR_PATH%
REM * BlueBrick *
ECHO Installing "BlueBrick"
xcopy /E /R /K /Y ".\BlueBrick\*.*" "C:\BlueBrick\"
xcopy /R /K /Y ".\Desktop Links\BlueBrick.lnk" "%PUBLIC%\Desktop\"
ECHO Associating "BlueBrick" Files
regedit /S "Register_BlueBrick_Files.reg"
REM * Emulators *
ECHO Installing "Emulators"
xcopy /E /R /K /Y ".\Emulators\*.*" "C:\Emulators\"
IF EXIST "%PUBLIC%\Desktop\Emulators\" RMDIR /S /Q "%PUBLIC%\Desktop\Emulators"
xcopy /E /R /K /Y ".\Desktop Links\Emulators\*.lnk" "%PUBLIC%\Desktop\Emulators\"
xcopy /E /R /K /Y ".\Desktop Links\Emulators\*.url" "%PUBLIC%\Desktop\Emulators\"
xcopy /E /R /K /Y ".\Desktop Links\Emulators\*.txt" "%PUBLIC%\Desktop\Emulators\"
PAUSE
