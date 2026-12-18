@echo off
set "FXC=%~1"
set "OUT=%~2"
set "SRC=%~dp0"
if not exist "%FXC%" if exist "%ProgramFiles(x86)%\Windows Kits\8.1\bin\x64\fxc.exe" set "FXC=%ProgramFiles(x86)%\Windows Kits\8.1\bin\x64\fxc.exe"
if not exist "%FXC%" if exist "%ProgramFiles(x86)%\Windows Kits\8.0\bin\x64\fxc.exe" set "FXC=%ProgramFiles(x86)%\Windows Kits\8.0\bin\x64\fxc.exe"
if not exist "%FXC%" echo fxc.exe not found & exit /b 1
if not exist "%OUT%" mkdir "%OUT%"
if not exist "%OUT%\tmp" mkdir "%OUT%\tmp"

call :compile main_VS.hlsl vs_4_0 main VS_Compressed g_main_VS_Compressed COMPRESSED
if errorlevel 1 exit /b 1
call :compile main_VS.hlsl vs_4_0 main VS_PF3_TF2_CB4_NB4_XW1 g_main_VS_PF3_TF2_CB4_NB4_XW1
if errorlevel 1 exit /b 1
call :compile main_VS.hlsl vs_4_0 main VS_PF3_TF2_CB4_NB4_XW1_LIGHTING g_main_VS_PF3_TF2_CB4_NB4_XW1_LIGHTING LIGHTING
if errorlevel 1 exit /b 1
call :compile main_VS.hlsl vs_4_0 main VS_PF3_TF2_CB4_NB4_XW1_TEXGEN g_main_VS_PF3_TF2_CB4_NB4_XW1_TEXGEN TEXGEN
if errorlevel 1 exit /b 1
call :compile screen_VS.hlsl vs_4_0 VS_ScreenSpace VS_ScreenSpace g_main_VS_ScreenSpace
if errorlevel 1 exit /b 1
call :compile screen_VS.hlsl vs_4_0 VS_ScreenClear VS_ScreenClear g_main_VS_ScreenClear
if errorlevel 1 exit /b 1
call :compile main_PS.hlsl ps_4_0 main PS_Standard g_main_PS_Standard
if errorlevel 1 exit /b 1
call :compile main_PS.hlsl ps_4_0 main PS_TextureProjection g_main_PS_TextureProjection TEXTURE_PROJECTION
if errorlevel 1 exit /b 1
call :compile main_PS.hlsl ps_4_0 main PS_ForceLOD g_main_PS_ForceLOD FORCE_LOD
if errorlevel 1 exit /b 1
call :compile screen_PS.hlsl ps_4_0 PS_ScreenSpace PS_ScreenSpace g_main_PS_ScreenSpace
if errorlevel 1 exit /b 1
call :compile screen_PS.hlsl ps_4_0 PS_ScreenClear PS_ScreenClear g_main_PS_ScreenClear
if errorlevel 1 exit /b 1
exit /b 0

:compile
set "DEF="
if not "%~6"=="" set "DEF=/D %~6"
"%FXC%" /O3 /nologo /T %~2 /E %~3 %DEF% /Fh "%OUT%\tmp\%~4.h" /Vn %~5 "%SRC%%~1"
if errorlevel 1 exit /b 1
fc /b "%OUT%\tmp\%~4.h" "%OUT%\%~4.h" >nul 2>&1
if errorlevel 1 copy /y "%OUT%\tmp\%~4.h" "%OUT%\%~4.h" >nul
exit /b 0
