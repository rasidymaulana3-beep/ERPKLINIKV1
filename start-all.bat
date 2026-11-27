@echo off
title ERP Klinik - Launcher
echo ============================================
echo  ERP KLINIK MULTI-CABANG - Startup Script
echo ============================================
echo.

echo [1/7] Memulai Cloud Backend (Node.js) - Port 5180...
start "Cloud Backend :5180" /D "C:\laragon\www\ERPKLINIKV1-main\servercloud\backend" node sync-hub.mjs

timeout /t 3 /nobreak >nul

echo [2/7] Memulai Klinik Utama Backend (.NET) - Port 5181...
start "Klinik Utama Backend :5181" /D "C:\laragon\www\ERPKLINIKV1-main\serverlocal\klinikutama\backend" dotnet run --urls http://localhost:5181

echo [3/7] Memulai Klinik Pratama Backend (.NET) - Port 5182...
start "Klinik Pratama Backend :5182" /D "C:\laragon\www\ERPKLINIKV1-main\serverlocal\klinikpratama\backend" dotnet run --urls http://localhost:5182

echo [4/7] Memulai Apotek Backend (.NET) - Port 5183...
start "Apotek Backend :5183" /D "C:\laragon\www\ERPKLINIKV1-main\serverlocal\apotek\backend" dotnet run --urls http://localhost:5183

echo.
echo [5/7] Memulai Cloud Frontend (Angular) - Port 4200...
start "Cloud Frontend :4200" /D "C:\laragon\www\ERPKLINIKV1-main\servercloud\frontend" cmd /c "npm run start"

echo [6/7] Memulai Klinik Utama Frontend (Angular) - Port 4201...
start "Klinik Utama Frontend :4201" /D "C:\laragon\www\ERPKLINIKV1-main\serverlocal\klinikutama\frontend" cmd /c "npm run start"

echo [7/7] Memulai Klinik Pratama Frontend (Angular) - Port 4202...
start "Klinik Pratama Frontend :4202" /D "C:\laragon\www\ERPKLINIKV1-main\serverlocal\klinikpratama\frontend" cmd /c "npm run start"

rem echo [8/8] Memulai Apotek Frontend (Angular) - Port 4203...
rem start "Apotek Frontend :4203" /D "C:\laragon\www\ERPKLINIKV1-main\serverlocal\apotek\frontend" cmd /c "npm run start"

echo.
echo ============================================
echo  Semua service sedang dijalankan!
echo  Backend services perlu ~30 detik untuk siap.
echo  Frontend Angular perlu ~60-90 detik untuk siap.
echo.
echo  URL Akses:
echo   Cloud VPS       : http://localhost:4200
echo   Klinik Utama    : http://localhost:4201
echo   Klinik Pratama  : http://localhost:4202
echo   Apotek          : http://localhost:4203 (jika node_modules terinstall)
echo.
echo  API Backends:
echo   Cloud API       : http://localhost:5180/api
echo   Klinik Utama API: http://localhost:5181/api
echo   Klinik Pratama  : http://localhost:5182/api
echo   Apotek API      : http://localhost:5183/api
echo ============================================
pause
