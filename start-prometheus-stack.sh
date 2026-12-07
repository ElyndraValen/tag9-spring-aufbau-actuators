#!/bin/bash

echo ""
echo "================================================================"
echo "   Prometheus + Grafana Monitoring Stack"
echo "   JavaFleet Training"
echo "================================================================"
echo ""

# Pruefe ob Docker laeuft
if ! docker info > /dev/null 2>&1; then
    echo "[FEHLER] Docker laeuft nicht!"
    echo "         Bitte starte Docker und versuche es erneut."
    exit 1
fi

echo "[OK] Docker laeuft"
echo ""

# Zum Skript-Verzeichnis wechseln
cd "$(dirname "$0")"

# Docker Compose starten
echo "[1/3] Starte Prometheus, Grafana, Alertmanager..."
docker-compose -f complete-monitoring-stack/docker-compose.yml up -d

if [ $? -ne 0 ]; then
    echo "[FEHLER] Docker Compose fehlgeschlagen!"
    exit 1
fi

echo ""
echo "[2/3] Warte 10 Sekunden auf Container-Start..."
sleep 10

# Spring Boot App starten
echo ""
echo "[3/3] Starte Spring Boot App (Port 8080)..."
cd complete-monitoring-stack && mvn spring-boot:run &
cd ..

echo ""
echo "================================================================"
echo "                 Stack wird gestartet!"
echo "================================================================"
echo ""
echo "  Spring Boot App:    http://localhost:8090"
echo "  Prometheus:         http://localhost:9090"
echo "  Grafana:            http://localhost:3000  (admin/admin)"
echo "  Alertmanager:       http://localhost:9093"
echo ""
echo "----------------------------------------------------------------"
echo "  Zum Beenden: ./stop-prometheus-stack.sh ausfuehren"
echo "================================================================"
echo ""

# Browser oeffnen (funktioniert auf Linux und Mac)
sleep 15
if command -v xdg-open > /dev/null; then
    xdg-open http://localhost:8090
    xdg-open http://localhost:9090
    xdg-open http://localhost:3000
elif command -v open > /dev/null; then
    open http://localhost:8090
    open http://localhost:9090
    open http://localhost:3000
fi

echo "Druecke Enter zum Beenden..."
read
