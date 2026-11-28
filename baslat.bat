@echo off
rem Carpim Tablosu - yerel sunucuyu baslatir ve uygulamayi Chrome'da acar.
rem Ek kurulum gerekmez (Windows'un kendi PowerShell'i kullanilir).
rem Bu pencere acik kaldigi surece uygulama calisir; kapatmak icin pencereyi kapatin.
cd /d "%~dp0"
title Carpim Tablosu (kapatmak icin bu pencereyi kapatin)

set "URL=http://localhost:8765/index.html"
set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%LocalAppData%\Google\Chrome\Application\chrome.exe"

if exist "%CHROME%" (
  start "" /b cmd /c "timeout /t 2 /nobreak >nul & start "" "%CHROME%" "%URL%""
) else (
  echo Chrome bulunamadi; varsayilan tarayici aciliyor. Sesli cevap icin Chrome ya da Edge gerekir.
  start "" /b cmd /c "timeout /t 2 /nobreak >nul & start "" "%URL%""
)

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0sunucu.ps1"
if errorlevel 1 pause
