#!/bin/bash

# =============================================================================
# Traffic Generator - Testdaten
# =============================================================================

echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║              Traffic Generator - Testdaten                   ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""
echo "Generiere Requests auf die Demo Client App..."
echo "(Drücke Ctrl+C zum Beenden)"
echo ""

while true; do
    # Health Endpoint
    curl -s http://localhost:8080/actuator/health > /dev/null 2>&1

    # Info Endpoint
    curl -s http://localhost:8080/actuator/info > /dev/null 2>&1

    # Metrics Endpoint
    curl -s http://localhost:8080/actuator/metrics > /dev/null 2>&1

    # Environment Endpoint
    curl -s http://localhost:8080/actuator/env > /dev/null 2>&1

    # Feedback
    echo "[$(date +%H:%M:%S)] 4 Requests gesendet..."

    sleep 2
done
