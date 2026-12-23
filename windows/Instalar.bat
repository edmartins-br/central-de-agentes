@echo off
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0instalar.ps1" %*
set codigo=%errorlevel%
if not "%~1"=="-Sim" pause
exit /b %codigo%
