@echo off
title WashSmart 3T - Flutter Mobile App
cd /d "%~dp0WashSmart3T_Mobile"
echo ========================================================
echo  WashSmart 3T - Mobile App (Flutter Web / Port 5600)
echo ========================================================
start http://localhost:5600/
python -m http.server 5600 --directory build\web
pause
