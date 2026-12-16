@echo off
chcp 65001 >nul
title Avatar Tracker - Local Server
color 0A

echo  _    _             _       _____ _             
echo | |  | |           | |     / ____| |            
echo | |  | | ___  _ __ | |_   | (___ | |_ __ _ _ __ 
echo | |/\| |/ _ \| '_ \| __|   \___ \| __/ _` | '__|
echo \  /\  / (_) | | | | |_    ____) | || (_| | |   
echo  \/  \/ \___/|_| |_|\__|  |_____/ \__\__,_|_|   
echo                                                
echo  Avatar Tracker - Local Server
echo ========================================
echo.

set "DIR=%~dp0"
cd /d "%DIR%"

if not exist "index.html" (
    echo [ERROR] No se encuentra index.html en %DIR%
    pause
    exit /b 1
)

echo Directorio: %DIR%
echo.

REM Buscar servidor disponible
set PORT=8080
set SERVED=0

REM Python
python -c "import sys; sys.exit(0)" 2>nul && set PYTHON=python
py -c "import sys; sys.exit(0)" 2>nul && set PYTHON=py
python3 -c "import sys; sys.exit(0)" 2>nul && set PYTHON=python3

if defined PYTHON (
    echo [INFO] Usando Python (%PYTHON%)
    start "" "http://localhost:8080"
    %PYTHON% -m http.server 8080
    goto :EOF
)

REM Node.js / npx
npx --version >nul 2>&1
if not errorlevel 1 (
    echo [INFO] Usando npx serve
    start "" "http://localhost:8080"
    npx serve -p 8080 -s .
    goto :EOF
)

REM PHP
php -v >nul 2>&1
if not errorlevel 1 (
    echo [INFO] Usando PHP
    start "" "http://localhost:8080"
    php -S localhost:8080
    goto :EOF
)

REM dotnet serve
dotnet tool list -g 2>nul | findstr /i "dotnet-serve" >nul
if not errorlevel 1 (
    echo [INFO] Usando dotnet serve
    start "" "http://localhost:8080"
    dotnet serve -p 8080 -d .
    goto :EOF
)

echo.
echo [ERROR] No se encontro ningun servidor HTTP disponible.
echo.
echo Instala uno de estos:
echo   - Python:   https://python.org/downloads
echo   - Node.js:  https://nodejs.org  (incluye npx)
echo   - PHP:      https://php.net/downloads
echo   - .NET:     dotnet tool install -g dotnet-serve
echo.
echo O abre index.html directamente en tu navegador (algunas funciones CORS no funcionaran).
echo.
pause
exit /b 1