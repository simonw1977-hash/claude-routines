@echo off
set PROMPT_FILE=%~dp0email-triage.md
set LOG_FILE=%~dp0logs\email-triage-%date:~-4,4%%date:~-10,2%%date:~-7,2%.log

if not exist "%~dp0logs" mkdir "%~dp0logs"

echo [%date% %time%] Starting email triage... >> "%LOG_FILE%"
"C:\Users\woosi\AppData\Roaming\npm\claude.cmd" --print --dangerously-skip-permissions < "%PROMPT_FILE%" >> "%LOG_FILE%" 2>&1
echo [%date% %time%] Email triage complete. >> "%LOG_FILE%"
