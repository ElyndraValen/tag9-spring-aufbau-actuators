@echo off
chcp 65001 >nul
title Traffic Generator - Testdaten

echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║              Traffic Generator - Testdaten                   ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.
echo Generiere Requests auf die Demo Client App...
echo (Druecke Ctrl+C zum Beenden)
echo.

:loop
:: Health Endpoint
curl -s http://localhost:8080/actuator/health >nul 2>&1

:: Info Endpoint
curl -s http://localhost:8080/actuator/info >nul 2>&1

:: Metrics Endpoint
curl -s http://localhost:8080/actuator/metrics >nul 2>&1

:: Environment Endpoint
curl -s http://localhost:8080/actuator/env >nul 2>&1

:: Kleines Feedback
echo [%time%] 4 Requests gesendet...

:: Kurze Pause
timeout /t 2 /nobreak >nul

goto loop
