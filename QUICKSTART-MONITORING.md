# Spring Boot Admin - Schnellstart (ohne Docker)

## Voraussetzungen

- **Java 17+** installiert
- **Maven** installiert und im PATH
- **curl** für Traffic-Generierung (optional)

## Schnellstart

### Windows

```batch
# Monitoring Stack starten
start-monitoring.bat

# Traffic generieren (optional, in separatem Fenster)
generate-traffic.bat

# Alles beenden
stop-monitoring.bat
```

### Linux / macOS

```bash
# Ausführbar machen (einmalig)
chmod +x start-monitoring.sh generate-traffic.sh

# Monitoring Stack starten
./start-monitoring.sh

# Traffic generieren (optional, in separatem Terminal)
./generate-traffic.sh
```

## URLs

| Service | URL | Beschreibung |
|---------|-----|--------------|
| **Admin UI** | http://localhost:8888 | Spring Boot Admin Dashboard |
| **Demo Client** | http://localhost:8080 | Demo-Anwendung |
| **H2 Console** | http://localhost:8080/h2-console | Datenbank-Konsole |

## Was du in der Admin UI siehst

Nach dem Start siehst du in der Admin UI (http://localhost:8888):

1. **Applications** - Alle registrierten Anwendungen
2. **Details** - Klick auf eine Anwendung zeigt:
   - Health Status
   - Umgebungsvariablen
   - JVM Metriken
   - Loglevels (änderbar!)
   - Thread Dump
   - Heap Dump
   - HTTP Traces

## Architektur

```
┌─────────────────────────────────────────────────────┐
│              Spring Boot Admin Server               │
│                  (Port 8888)                        │
│                                                     │
│   - Sammelt Actuator-Daten aller Clients           │
│   - Visualisiert Health, Metrics, Logs             │
│   - Keine externe Infrastruktur nötig!             │
└─────────────────────────────────────────────────────┘
                        ▲
                        │ HTTP (Actuator Endpoints)
                        │
        ┌───────────────┼───────────────┐
        │               │               │
        ▼               ▼               ▼
┌──────────────┐ ┌──────────────┐ ┌──────────────┐
│ Demo Client  │ │ Actuator     │ │ Custom       │
│ (8080)       │ │ Basics       │ │ Metrics      │
│              │ │ (8081)       │ │ (8082)       │
└──────────────┘ └──────────────┘ └──────────────┘
```

## Manuelle Ausführung (Schritt für Schritt)

Falls die Batch-Dateien nicht funktionieren:

### 1. Admin Server starten (Terminal 1)
```bash
cd spring-boot-admin-server
mvn spring-boot:run
```

### 2. Demo Client starten (Terminal 2)
```bash
cd spring-boot-admin-client
mvn spring-boot:run
```

### 3. Weitere Clients (optional, Terminal 3+)
```bash
cd actuator-basics
mvn spring-boot:run -Dspring-boot.run.arguments="--server.port=8081 --spring.boot.admin.client.url=http://localhost:8888"
```

## Troubleshooting

### Port bereits belegt
```bash
# Windows: Prozess auf Port finden und beenden
netstat -ano | findstr :8888
taskkill /PID <PID> /F

# Linux/Mac: Prozess auf Port finden und beenden
lsof -i :8888
kill <PID>
```

### Maven nicht gefunden
```bash
# Installation prüfen
mvn --version

# Falls nicht installiert:
# Windows: Download von https://maven.apache.org/download.cgi
# Linux: sudo apt install maven
# macOS: brew install maven
```

## Vergleich: Spring Boot Admin vs. Prometheus/Grafana

| Feature | Spring Boot Admin | Prometheus + Grafana |
|---------|-------------------|---------------------|
| Installation | Nur Java | Docker oder Binaries |
| Konfiguration | Minimal | YAML-Dateien nötig |
| Lernkurve | Flach | Steiler |
| Real-time Logs | Ja | Nein (ohne Loki) |
| Log-Level ändern | Ja | Nein |
| Thread Dumps | Ja | Nein |
| Alerting | Basis | Umfangreich |
| Historische Daten | Begrenzt | Unbegrenzt |
| Production Ready | Ja | Ja |

**Fazit:** Spring Boot Admin ist perfekt für Entwicklung und kleinere Deployments. Für große Systeme mit langfristiger Metrik-Speicherung ist Prometheus + Grafana besser geeignet.
