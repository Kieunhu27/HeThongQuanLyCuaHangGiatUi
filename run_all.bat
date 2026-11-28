@echo off
title WashSmart 3T - He Thong Quan Ly & Dieu Phoi Giat Ui Thong Minh
echo ========================================================
echo       KHOI DONG TOAN BO HE THONG WASHSMART 3T
echo ========================================================

echo [1/3] Dang khoi dong Backend API (.NET 8) tren cong 5085...
start "WashSmart Backend API (Port 5085)" cmd /k "cd /d %~dp0WashSmart3T_Backend && dotnet run --urls http://localhost:5085"
timeout /t 3 /nobreak >nul

echo [2/3] Dang khoi dong Web Portal tren cong 5500...
start "WashSmart Web Portal (Port 5500)" cmd /k "cd /d %~dp0WashSmart3T_Web && python -m http.server 5500"
timeout /t 2 /nobreak >nul

echo [3/3] Dang khoi dong Mobile App Web tren cong 5600...
start "WashSmart Mobile Web (Port 5600)" cmd /k "cd /d %~dp0WashSmart3T_Mobile && python -m http.server 5600 --directory build\web"
timeout /t 2 /nobreak >nul

start http://localhost:5085/swagger
start http://localhost:5500/login.html
start http://localhost:5600/

echo ========================================================
echo  HE THONG DA KHOI DONG THANH CONG!
echo  - Backend API: http://localhost:5085/swagger
echo  - Web Portal:  http://localhost:5500
echo  - Mobile Web:  http://localhost:5600
echo ========================================================
pause
