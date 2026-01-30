#!/bin/bash

# =============================================================================
# Kompletter Monitoring Stack - Startscript
# JavaFleet Training - Tag 9: Spring Boot Actuator
# =============================================================================

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

# Farben für Output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# PIDs für Cleanup
declare -a PIDS=()

# =============================================================================
# Funktionen
# =============================================================================

print_banner() {
    echo ""
    echo -e "${BLUE}╔══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${BLUE}║     Kompletter Monitoring Stack - JavaFleet Training         ║${NC}"
    echo -e "${BLUE}║          Prometheus + Grafana + Spring Boot Apps             ║${NC}"
    echo -e "${BLUE}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

print_help() {
    echo "Verwendung: $0 [OPTION]"
    echo ""
    echo "Optionen:"
    echo "  --all          Startet ALLES (Docker + alle Spring Boot Apps)"
    echo "  --docker       Nur Docker-Container (Prometheus, Grafana, Alertmanager)"
    echo "  --monitoring   Docker + complete-monitoring-stack App (Port 8090)"
    echo "  --admin        Docker + Spring Boot Admin Server/Client (Ports 8888/8080)"
    echo "  --stop         Stoppt alle laufenden Services"
    echo "  --status       Zeigt Status aller Services"
    echo "  -h, --help     Diese Hilfe anzeigen"
    echo ""
    echo "Ports:"
    echo "  Prometheus:              9090"
    echo "  Grafana:                 3000  (admin/admin)"
    echo "  Alertmanager:            9093"
    echo "  complete-monitoring:     8090"
    echo "  Spring Boot Admin:       8888"
    echo "  Admin Client:            8080"
    echo ""
}

cleanup() {
    echo ""
    echo -e "${YELLOW}[INFO] Beende alle Prozesse...${NC}"
    for pid in "${PIDS[@]}"; do
        kill "$pid" 2>/dev/null || true
    done
    exit 0
}

trap cleanup SIGINT SIGTERM

check_prerequisites() {
    echo -e "${BLUE}[CHECK]${NC} Prüfe Voraussetzungen..."

    if ! command -v docker &> /dev/null; then
        echo -e "${RED}[FEHLER] Docker ist nicht installiert!${NC}"
        exit 1
    fi

    if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
        echo -e "${RED}[FEHLER] Docker Compose ist nicht installiert!${NC}"
        exit 1
    fi

    if ! command -v mvn &> /dev/null; then
        echo -e "${RED}[FEHLER] Maven ist nicht installiert!${NC}"
        exit 1
    fi

    echo -e "${GREEN}[OK]${NC} Alle Voraussetzungen erfüllt"
    echo ""
}

start_docker() {
    echo -e "${BLUE}[DOCKER]${NC} Starte Prometheus, Grafana, Alertmanager..."
    cd "$SCRIPT_DIR/complete-monitoring-stack"

    # Versuche docker-compose oder docker compose
    if command -v docker-compose &> /dev/null; then
        docker-compose up -d
    else
        docker compose up -d
    fi

    cd "$SCRIPT_DIR"
    echo -e "${GREEN}[OK]${NC} Docker-Container gestartet"
    sleep 3
}

stop_docker() {
    echo -e "${BLUE}[DOCKER]${NC} Stoppe Docker-Container..."
    cd "$SCRIPT_DIR/complete-monitoring-stack"

    if command -v docker-compose &> /dev/null; then
        docker-compose down 2>/dev/null || true
    else
        docker compose down 2>/dev/null || true
    fi

    cd "$SCRIPT_DIR"
    echo -e "${GREEN}[OK]${NC} Docker-Container gestoppt"
}

start_monitoring_app() {
    echo -e "${BLUE}[APP]${NC} Starte complete-monitoring-stack (Port 8090)..."
    cd "$SCRIPT_DIR/complete-monitoring-stack"
    mvn spring-boot:run -DskipTests -q &
    PIDS+=($!)
    cd "$SCRIPT_DIR"
    echo -e "${GREEN}[OK]${NC} complete-monitoring-stack wird gestartet..."
}

start_admin_server() {
    echo -e "${BLUE}[APP]${NC} Starte Spring Boot Admin Server (Port 8888)..."
    cd "$SCRIPT_DIR/spring-boot-admin-server"
    mvn spring-boot:run -DskipTests -q &
    PIDS+=($!)
    cd "$SCRIPT_DIR"
    echo -e "${GREEN}[OK]${NC} Admin Server wird gestartet..."
}

start_admin_client() {
    echo -e "${BLUE}[APP]${NC} Starte Spring Boot Admin Client (Port 8080)..."
    cd "$SCRIPT_DIR/spring-boot-admin-client"
    mvn spring-boot:run -DskipTests -q &
    PIDS+=($!)
    cd "$SCRIPT_DIR"
    echo -e "${GREEN}[OK]${NC} Admin Client wird gestartet..."
}

stop_spring_apps() {
    echo -e "${BLUE}[STOP]${NC} Stoppe Spring Boot Anwendungen..."
    pkill -f "spring-boot:run" 2>/dev/null || true
    pkill -f "complete-monitoring-stack" 2>/dev/null || true
    pkill -f "spring-boot-admin" 2>/dev/null || true
    echo -e "${GREEN}[OK]${NC} Spring Boot Anwendungen gestoppt"
}

show_status() {
    echo ""
    echo -e "${BLUE}╔══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${BLUE}║                      Service Status                          ║${NC}"
    echo -e "${BLUE}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo ""

    # Docker Container
    echo -e "${YELLOW}Docker Container:${NC}"
    for container in prometheus grafana alertmanager; do
        if docker ps --format '{{.Names}}' | grep -q "^${container}$"; then
            echo -e "  ${GREEN}●${NC} $container: läuft"
        else
            echo -e "  ${RED}○${NC} $container: gestoppt"
        fi
    done
    echo ""

    # HTTP Endpoints
    echo -e "${YELLOW}HTTP Endpoints:${NC}"

    if curl -s http://localhost:9090/-/healthy > /dev/null 2>&1; then
        echo -e "  ${GREEN}●${NC} Prometheus (9090): erreichbar"
    else
        echo -e "  ${RED}○${NC} Prometheus (9090): nicht erreichbar"
    fi

    if curl -s http://localhost:3000/api/health > /dev/null 2>&1; then
        echo -e "  ${GREEN}●${NC} Grafana (3000): erreichbar"
    else
        echo -e "  ${RED}○${NC} Grafana (3000): nicht erreichbar"
    fi

    if curl -s http://localhost:8090/actuator/health > /dev/null 2>&1; then
        echo -e "  ${GREEN}●${NC} Monitoring App (8090): erreichbar"
    else
        echo -e "  ${RED}○${NC} Monitoring App (8090): nicht erreichbar"
    fi

    if curl -s http://localhost:8888/actuator/health > /dev/null 2>&1; then
        echo -e "  ${GREEN}●${NC} Admin Server (8888): erreichbar"
    else
        echo -e "  ${RED}○${NC} Admin Server (8888): nicht erreichbar"
    fi

    if curl -s http://localhost:8080/actuator/health > /dev/null 2>&1; then
        echo -e "  ${GREEN}●${NC} Admin Client (8080): erreichbar"
    else
        echo -e "  ${RED}○${NC} Admin Client (8080): nicht erreichbar"
    fi

    echo ""
}

print_urls() {
    echo ""
    echo -e "${GREEN}╔══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║                    Verfügbare URLs                           ║${NC}"
    echo -e "${GREEN}╠══════════════════════════════════════════════════════════════╣${NC}"
    echo -e "${GREEN}║                                                              ║${NC}"
    echo -e "${GREEN}║  Grafana:              http://localhost:3000  (admin/admin)  ║${NC}"
    echo -e "${GREEN}║  Prometheus:           http://localhost:9090                 ║${NC}"
    echo -e "${GREEN}║  Alertmanager:         http://localhost:9093                 ║${NC}"
    echo -e "${GREEN}║  Spring Boot App:      http://localhost:8090                 ║${NC}"
    echo -e "${GREEN}║  Spring Boot Admin:    http://localhost:8888                 ║${NC}"
    echo -e "${GREEN}║                                                              ║${NC}"
    echo -e "${GREEN}╠══════════════════════════════════════════════════════════════╣${NC}"
    echo -e "${GREEN}║  Zum Beenden: Drücke Ctrl+C                                  ║${NC}"
    echo -e "${GREEN}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

wait_for_services() {
    echo ""
    echo -e "${YELLOW}[INFO]${NC} Warte auf Services (ca. 30 Sekunden)..."
    sleep 30
    show_status
}

# =============================================================================
# Hauptprogramm
# =============================================================================

print_banner

case "${1:-}" in
    --all)
        check_prerequisites
        start_docker
        sleep 5
        start_monitoring_app
        start_admin_server
        sleep 15
        start_admin_client
        print_urls
        wait_for_services
        echo -e "${GREEN}[INFO]${NC} Stack läuft. Drücke Ctrl+C zum Beenden."
        wait
        ;;
    --docker)
        check_prerequisites
        start_docker
        print_urls
        show_status
        ;;
    --monitoring)
        check_prerequisites
        start_docker
        sleep 5
        start_monitoring_app
        print_urls
        wait_for_services
        echo -e "${GREEN}[INFO]${NC} Stack läuft. Drücke Ctrl+C zum Beenden."
        wait
        ;;
    --admin)
        check_prerequisites
        start_docker
        sleep 5
        start_admin_server
        sleep 15
        start_admin_client
        print_urls
        wait_for_services
        echo -e "${GREEN}[INFO]${NC} Stack läuft. Drücke Ctrl+C zum Beenden."
        wait
        ;;
    --stop)
        stop_spring_apps
        stop_docker
        echo -e "${GREEN}[OK]${NC} Alle Services gestoppt"
        ;;
    --status)
        show_status
        ;;
    -h|--help)
        print_help
        ;;
    *)
        print_help
        exit 1
        ;;
esac
