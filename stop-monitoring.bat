@echo off
chcp 65001 >nul

echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║              Beende alle Spring Boot Anwendungen             ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.

echo [INFO] Suche Java-Prozesse auf Ports 8080, 8081, 8082, 8888...
echo.

:: Beende Prozesse auf den verwendeten Ports
for %%p in (8080 8081 8082 8888) do (
    for /f "tokens=5" %%a in ('netstat -ano ^| findstr :%%p ^| findstr LISTENING 2^>nul') do (
        echo [INFO] Beende Prozess auf Port %%p (PID: %%a)
        taskkill /PID %%a /F >nul 2>&1
    )
)

echo.
echo [INFO] Alle Anwendungen beendet.
echo.
pause
