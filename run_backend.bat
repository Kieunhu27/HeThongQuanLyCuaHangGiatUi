@echo off
title WashSmart 3T - Backend API
cd /d "%~dp0WashSmart3T_Backend"
echo ========================================================
echo  WashSmart 3T - Backend Web API (.NET 8)
echo  Listening: http://localhost:5085
echo  Swagger UI: http://localhost:5085/swagger
echo ========================================================
dotnet run --urls "http://localhost:5085"
pause
