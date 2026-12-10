@ECHO OFF
IF "%OS%"=="Windows_NT" SET CUR_PATH=%~dp0
IF NOT "%OS%"=="Windows_NT" SET CUR_PATH=..
CD %CUR_PATH%
REM * FUSE *
ECHO Configurating "FUSE"
xcopy /R /K /Y ".\Configs\fuse.cfg" "%USERPROFILE%\"
xcopy /R /K /Y ".\Configs\fuse_PrintOut.txt" "%USERPROFILE%\"
REM * droiD64 *
ECHO Configurating "droiD64"
xcopy /R /K /Y ".\Configs\.droiD64.cfg" "%USERPROFILE%\"
REM * VICE *
ECHO Configurating "VICE"
xcopy /E /R /K /Y ".\Configs\vice\*.*" "%USERPROFILE%\AppData\Roaming\vice\"
REM * ScummVM *
ECHO Configurating "ScummVM"
xcopy /E /R /K /Y ".\Configs\ScummVM\*.*" "%USERPROFILE%\AppData\Roaming\ScummVM\"
REM * DOSBox *
ECHO Configurating "DOSBox"
xcopy /E /R /K /Y ".\Configs\DOSBox\*.*" "%USERPROFILE%\AppData\Local\DOSBox\"
REM * BlueBrick *
ECHO Configurating "BlueBrick"
xcopy /E /R /K /Y ".\Configs\bluebrick.lswproject.com\*.*" "%USERPROFILE%\AppData\Local\bluebrick.lswproject.com\"
ECHO Copying "BlueBrick" LEGO Train Tracks files
IF EXIST "%USERPROFILE%\Documents\LEGO Train Tracks\" (
  IF NOT EXIST "%USERPROFILE%\Documents\LEGO\BlueBrick\" MKDIR "%USERPROFILE%\Documents\LEGO\BlueBrick"
  attrib +S "%USERPROFILE%\Documents\LEGO"
	MOVE /Y "%USERPROFILE%\Documents\LEGO Train Tracks\*.*" "%USERPROFILE%\Documents\LEGO\BlueBrick\"
	RMDIR /S /Q "%USERPROFILE%\Documents\LEGO Train Tracks"
)
xcopy /E /R /K /Y ".\MyDocs\LEGO\*.*" "%USERPROFILE%\Documents\LEGO\"
attrib +S "%USERPROFILE%\Documents\LEGO"
PAUSE
