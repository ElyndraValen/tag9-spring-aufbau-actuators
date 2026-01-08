#!/bin/bash

# =============================================================================
# Spring Boot Admin - Monitoring Stack (ohne Docker)
# JavaFleet Training
# =============================================================================

echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║     Spring Boot Admin - Monitoring Stack (ohne Docker)       ║"
echo "║                      JavaFleet Training                      ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""

# Prüfe ob Maven installiert ist
if ! command -v mvn &> /dev/null; then
    echo "[FEHLER] Maven ist nicht installiert!"
    echo "         Installiere Maven: sudo apt install maven (Ubuntu/Debian)"
    echo "                           brew install maven (macOS)"
    exit 1
fi

echo "[INFO] Maven gefunden. Starte Monitoring Stack..."
echo ""

# Zum Projektverzeichnis wechseln
cd "$(dirname "$0")"

# Cleanup-Funktion für Ctrl+C
cleanup() {
    echo ""
    echo "[INFO] Beende alle Anwendungen..."
    kill $SERVER_PID $CLIENT_PID 2>/dev/null
    exit 0
}
trap cleanup SIGINT SIGTERM

# =============================================================================
# 1. Spring Boot Admin Server starten (Port 8888)
# =============================================================================
echo "[1/2] Starte Spring Boot Admin Server (Port 8888)..."
echo "      URL: http://localhost:8888"
cd spring-boot-admin-server
mvn spring-boot:run -q &
SERVER_PID=$!
cd ..

echo "      Warte 15 Sekunden auf Server-Start..."
sleep 15

# =============================================================================
# 2. Spring Boot Admin Client starten (Port 8080)
# =============================================================================
echo ""
echo "[2/2] Starte Demo Client App (Port 8080)..."
echo "      URL: http://localhost:8080"
cd spring-boot-admin-client
mvn spring-boot:run -q &
CLIENT_PID=$!
cd ..

# =============================================================================
# Fertig
# =============================================================================
echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║                    Stack wird gestartet!                     ║"
echo "╠══════════════════════════════════════════════════════════════╣"
echo "║                                                              ║"
echo "║  Spring Boot Admin UI:  http://localhost:8888                ║"
echo "║  Demo Client App:       http://localhost:8080                ║"
echo "║                                                              ║"
echo "║  Warte ca. 30 Sekunden bis alles bereit ist.                 ║"
echo "║                                                              ║"
echo "╠══════════════════════════════════════════════════════════════╣"
echo "║  Zum Beenden: Drücke Ctrl+C                                  ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""

# Browser öffnen (plattformabhängig)
sleep 20
if command -v xdg-open &> /dev/null; then
    xdg-open http://localhost:8888 2>/dev/null &
elif command -v open &> /dev/null; then
    open http://localhost:8888 2>/dev/null &
fi

echo "[INFO] Stack läuft. Drücke Ctrl+C zum Beenden."
echo ""

# Warte auf Beendigung
wait
