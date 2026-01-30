@echo off
title Stop Prometheus Stack

echo.
echo ================================================================
echo    Beende Prometheus + Grafana Stack
echo ================================================================
echo.

cd /d "%~dp0"

:: Docker Container stoppen
echo [1/2] Stoppe Docker Container...
docker-compose -f complete-monitoring-stack\docker-compose.yml down

:: Java Prozess auf Port 8090 beenden
echo.
echo [2/2] Beende Spring Boot App auf Port 8090...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :8090 ^| findstr LISTENING 2^>nul') do (
    echo        Beende Prozess PID: %%a
    taskkill /PID %%a /F >nul 2>&1
)

echo.
echo ================================================================
echo    Alles beendet!
echo ================================================================
echo.
pause
