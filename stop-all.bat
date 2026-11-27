@echo off
title ERP Klinik - Stop All
echo Menghentikan semua service ERP Klinik...
taskkill /F /IM node.exe /T 2>nul
taskkill /F /IM dotnet.exe /T 2>nul
echo Semua service telah dihentikan.
pause
