@echo off
title Prometheus + Grafana Stack

echo.
echo ================================================================
echo    Prometheus + Grafana Monitoring Stack
echo    JavaFleet Training
echo ================================================================
echo.

:: Pruefe ob Docker laeuft
docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo [FEHLER] Docker laeuft nicht!
    echo          Bitte starte Docker Desktop und warte bis es bereit ist.
    echo.
    pause
    exit /b 1
)

echo [OK] Docker laeuft
echo.

:: Zum Projektverzeichnis wechseln
cd /d "%~dp0"

:: Docker Compose starten
echo [1/3] Starte Prometheus, Grafana, Alertmanager...
docker-compose -f complete-monitoring-stack\docker-compose.yml up -d

if %errorlevel% neq 0 (
    echo [FEHLER] Docker Compose fehlgeschlagen!
    pause
    exit /b 1
)

echo.
echo [2/3] Warte 10 Sekunden auf Container-Start...
timeout /t 10 /nobreak >nul

:: Spring Boot App starten
echo.
echo [3/3] Starte Spring Boot App (Port 8090)...
start "Spring Boot App (8090)" cmd /c "cd complete-monitoring-stack && mvn spring-boot:run"

echo.
echo ================================================================
echo                  Stack wird gestartet!
echo ================================================================
echo.
echo   Spring Boot App:    http://localhost:8090
echo   Prometheus:         http://localhost:9090
echo   Grafana:            http://localhost:3000  (admin/admin)
echo   Alertmanager:       http://localhost:9093
echo.
echo ----------------------------------------------------------------
echo   Zum Beenden: stop-prometheus-stack.bat ausfuehren
echo ================================================================
echo.

:: Browser oeffnen
timeout /t 15 /nobreak >nul
start http://localhost:9090
start http://localhost:3000

echo Druecke eine Taste zum Schliessen dieses Fensters...
pause >nul
