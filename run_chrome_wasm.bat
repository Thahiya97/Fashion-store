@echo off
cd /d "%~dp0"
if not exist "%~dp0..\bin\flutter.bat" (
  echo Flutter SDK not found. Expected: "%~dp0..\bin\flutter.bat"
  pause
  exit /b 1
)
if not exist "build\flutter_assets\shaders" mkdir "build\flutter_assets\shaders"
rem If default Chrome run still fails, WebAssembly + skwasm often avoids the impellerc path bug.
call "%~dp0..\bin\flutter.bat" run -d chrome --wasm %*
pause
