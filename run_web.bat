@echo off
title WashSmart 3T - Web Portal
cd /d "%~dp0WashSmart3T_Web"
echo ========================================================
echo  WashSmart 3T - Web Portal Quản Trị & Thu Ngân
echo  Listening: http://localhost:5500
echo ========================================================
python -m http.server 5500
pause
