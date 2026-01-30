#!/bin/bash

echo ""
echo "Oeffne alle Dashboards im Browser..."
echo ""

# Linux
if command -v xdg-open > /dev/null; then
    xdg-open http://localhost:8080
    xdg-open http://localhost:9090
    xdg-open http://localhost:3000
    xdg-open http://localhost:9093
# Mac
elif command -v open > /dev/null; then
    open http://localhost:8080
    open http://localhost:9090
    open http://localhost:3000
    open http://localhost:9093
fi

echo "Fertig!"
