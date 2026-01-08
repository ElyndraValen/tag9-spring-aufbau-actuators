@echo off
chcp 65001 >nul
title Spring Boot Admin - Monitoring Stack

echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║     Spring Boot Admin - Monitoring Stack (ohne Docker)       ║
echo ║                      JavaFleet Training                      ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.

:: Prüfe ob Maven installiert ist
where mvn >nul 2>&1
if %errorlevel% neq 0 (
    echo [FEHLER] Maven ist nicht installiert oder nicht im PATH!
    echo          Bitte installiere Maven: https://maven.apache.org/download.cgi
    pause
    exit /b 1
)

echo [INFO] Maven gefunden. Starte Monitoring Stack...
echo.

:: Zum Projektverzeichnis wechseln
cd /d "%~dp0"

:: =============================================================================
:: 1. Spring Boot Admin Server starten (Port 8888)
:: =============================================================================
echo [1/2] Starte Spring Boot Admin Server (Port 8888)...
echo       URL: http://localhost:8888
start "Admin Server (8888)" cmd /c "cd spring-boot-admin-server && mvn spring-boot:run"

:: Warte kurz, damit der Server Zeit hat zu starten
echo       Warte 15 Sekunden auf Server-Start...
timeout /t 15 /nobreak >nul

:: =============================================================================
:: 2. Spring Boot Admin Client starten (Port 8080)
:: =============================================================================
echo.
echo [2/2] Starte Demo Client App (Port 8080)...
echo       URL: http://localhost:8080
start "Demo Client (8080)" cmd /c "cd spring-boot-admin-client && mvn spring-boot:run"

:: =============================================================================
:: Fertig
:: =============================================================================
echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║                    Stack wird gestartet!                     ║
echo ╠══════════════════════════════════════════════════════════════╣
echo ║                                                              ║
echo ║  Spring Boot Admin UI:  http://localhost:8888                ║
echo ║  Demo Client App:       http://localhost:8080                ║
echo ║                                                              ║
echo ║  Warte ca. 30 Sekunden bis alles bereit ist.                 ║
echo ║                                                              ║
echo ╠══════════════════════════════════════════════════════════════╣
echo ║  Zum Beenden: Schliesse die beiden CMD-Fenster               ║
echo ║               oder druecke Ctrl+C in jedem Fenster           ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.

:: Browser öffnen nach kurzer Wartezeit
echo Oeffne Browser in 20 Sekunden...
timeout /t 20 /nobreak >nul
start http://localhost:8888

echo.
echo Druecke eine Taste zum Beenden dieses Fensters...
pause >nul
