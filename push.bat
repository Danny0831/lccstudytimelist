@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ===== 目前修改的檔案 =====
git status --short
echo.
set /p msg=請輸入這次修改的說明（直接按 Enter 則自動用日期）: 
if "%msg%"=="" set msg=更新 %date% %time%
git add -A
git commit -m "%msg%"
git push
echo.
echo 完成。若出現錯誤訊息，請截圖給負責維護的人。
pause
