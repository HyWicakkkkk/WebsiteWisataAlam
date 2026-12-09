@echo off
title SiWicak - Menjalankan Website Ekowisata Kalimantan
color 0A

echo ========================================================
echo       MEMULAI SERVER WEBPAGE SIWICAK (VUE 3 + TAILWIND)
echo ========================================================
echo.

cd /d "%~dp0"

echo [1/3] Memeriksa dependensi node_modules...
if not exist "node_modules\" (
    echo node_modules belum ditemukan, menginstall dependensi...
    call npm install
) else (
    echo Dependensi sudah terinstall.
)

echo.
echo [2/3] Membuka browser default ke http://localhost:5173 ...
start "" http://localhost:5173

echo.
echo [3/3] Menjalankan server Vite...
echo Tekan Ctrl + C di jendela ini untuk mematikan server.
echo ========================================================
echo.

call npm run dev -- --host --open

pause
