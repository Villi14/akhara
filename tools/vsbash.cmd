@echo off
rem Git Bash with the Visual Studio C++ environment (cl, ninja, cmake) on PATH.
rem Usage, from cmd or PowerShell:  tools\vsbash.cmd            (interactive)
rem                                 tools\vsbash.cmd tools/full_test.sh [options]
set "VCVARS=C:\Program Files\Microsoft Visual Studio\18\Community\VC\Auxiliary\Build\vcvars64.bat"
if not exist "%VCVARS%" set "VCVARS=C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"
if not exist "%VCVARS%" (
  echo vsbash: vcvars64.bat not found; edit tools\vsbash.cmd 1>&2
  exit /b 1
)
call "%VCVARS%" >nul
if "%~1"=="" (
  "C:\Program Files\Git\bin\bash.exe" --login -i
) else (
  "C:\Program Files\Git\bin\bash.exe" --login %*
)
