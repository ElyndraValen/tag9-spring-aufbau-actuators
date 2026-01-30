#!/bin/bash

echo ""
echo "================================================================"
echo "   Beende Prometheus + Grafana Stack"
echo "================================================================"
echo ""

cd "$(dirname "$0")"

# Docker Container stoppen
echo "[1/2] Stoppe Docker Container..."
docker-compose -f complete-monitoring-stack/docker-compose.yml down

# Java Prozess auf Port 8080 beenden
echo ""
echo "[2/2] Beende Spring Boot App auf Port 8080..."
PID=$(lsof -t -i:8080 2>/dev/null)
if [ -n "$PID" ]; then
    echo "       Beende Prozess PID: $PID"
    kill $PID 2>/dev/null
fi

echo ""
echo "================================================================"
echo "   Alles beendet!"
echo "================================================================"
echo ""
