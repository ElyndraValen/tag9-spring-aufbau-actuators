@echo off
echo.
echo Oeffne alle Dashboards im Browser...
echo.

start http://localhost:8090
start http://localhost:9090
start http://localhost:3000
start http://localhost:9093

echo Fertig!
timeout /t 2 >nul
