@echo off
chcp 65001 >nul
title Spring Boot Admin - Vollständiger Monitoring Stack

echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║   Spring Boot Admin - Vollstaendiger Stack (ohne Docker)     ║
echo ║                      JavaFleet Training                      ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.

:: Prüfe ob Maven installiert ist
where mvn >nul 2>&1
if %errorlevel% neq 0 (
    echo [FEHLER] Maven ist nicht installiert oder nicht im PATH!
    pause
    exit /b 1
)

cd /d "%~dp0"

:: =============================================================================
:: 1. Spring Boot Admin Server (Port 8888)
:: =============================================================================
echo [1/4] Starte Spring Boot Admin Server (Port 8888)...
start "Admin Server (8888)" cmd /c "cd spring-boot-admin-server && mvn spring-boot:run"
echo       Warte 15 Sekunden...
timeout /t 15 /nobreak >nul

:: =============================================================================
:: 2. Demo Client (Port 8080)
:: =============================================================================
echo [2/4] Starte Demo Client (Port 8080)...
start "Demo Client (8080)" cmd /c "cd spring-boot-admin-client && mvn spring-boot:run"
timeout /t 5 /nobreak >nul

:: =============================================================================
:: 3. Actuator Basics (Port 8081)
:: =============================================================================
echo [3/4] Starte Actuator Basics (Port 8081)...
start "Actuator Basics (8081)" cmd /c "cd actuator-basics && mvn spring-boot:run -Dspring-boot.run.arguments=\"--server.port=8081 --spring.boot.admin.client.url=http://localhost:8888 --spring.application.name=Actuator-Basics\""
timeout /t 5 /nobreak >nul

:: =============================================================================
:: 4. Custom Metrics (Port 8082)
:: =============================================================================
echo [4/4] Starte Custom Metrics (Port 8082)...
start "Custom Metrics (8082)" cmd /c "cd custom-metrics && mvn spring-boot:run -Dspring-boot.run.arguments=\"--server.port=8082 --spring.boot.admin.client.url=http://localhost:8888 --spring.application.name=Custom-Metrics\""

:: =============================================================================
:: Fertig
:: =============================================================================
echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║                Stack wird gestartet!                         ║
echo ╠══════════════════════════════════════════════════════════════╣
echo ║                                                              ║
echo ║  Spring Boot Admin UI:  http://localhost:8888                ║
echo ║                                                              ║
echo ║  Registrierte Anwendungen:                                   ║
echo ║    - Demo Client:       http://localhost:8080                ║
echo ║    - Actuator Basics:   http://localhost:8081                ║
echo ║    - Custom Metrics:    http://localhost:8082                ║
echo ║                                                              ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.

timeout /t 25 /nobreak >nul
start http://localhost:8888

pause >nul
