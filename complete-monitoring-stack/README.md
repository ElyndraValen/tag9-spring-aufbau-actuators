# Modul 6: Complete Monitoring Stack

## Was du hier lernst

- Production-ready Stack mit Docker Compose
- Prometheus + Grafana + Alertmanager
- Security für Actuator
- Alert Rules konfigurieren

## Was braucht Docker?

- **Ohne Docker:** die Spring Boot App (`mvn spring-boot:run`, Port **8090**) inklusive `/actuator/health`, `/actuator/metrics` und `/actuator/prometheus`.
- **Mit Docker:** Prometheus, Grafana und Alertmanager (`docker-compose.yml` liegt in diesem Ordner).

## Schnellstart mit Skript

Die Skripte liegen im **Hauptverzeichnis** des Projekts (eine Ebene höher). Windows: `.bat`, Linux/Mac: `.sh`.

### Alles starten (empfohlen)

```cmd
cd ..
start-prometheus-stack.bat
```

Linux/Mac: `cd .. && ./start-prometheus-stack.sh`

Startet automatisch:
1. Docker Container (Prometheus, Grafana, Alertmanager)
2. Spring Boot App auf Port 8090

### Traffic generieren

```cmd
generate-traffic.bat
```

Generiert kontinuierlich Requests auf die Actuator-Endpoints.

### Alles stoppen

```cmd
stop-prometheus-stack.bat
```

## Manueller Start

```bash
# 1. Docker Stack starten (in diesem Ordner - hier liegt die docker-compose.yml)
cd complete-monitoring-stack
docker-compose up -d

# 2. App starten
mvn spring-boot:run
```

## Services

| Service | URL | Login |
|---------|-----|-------|
| Spring Boot App | http://localhost:8090 | - |
| Actuator Prometheus | http://localhost:8090/actuator/prometheus | - |
| Prometheus | http://localhost:9090 | - |
| Grafana | http://localhost:3000 | admin/admin |
| Alertmanager | http://localhost:9093 | - |

## Grafana Dashboard importieren

1. Grafana öffnen: http://localhost:3000
2. Login: admin / admin
3. Linkes Menü: **Dashboards** -> **New** -> **Import**
4. Dashboard ID eingeben: **4701** (JVM Micrometer)
5. **Load** klicken
6. Datasource "Prometheus" auswählen
7. **Import** klicken

### Empfohlene Dashboard IDs

| ID | Name | Beschreibung |
|----|------|--------------|
| 4701 | JVM (Micrometer) | JVM Metriken |
| 12900 | Spring Boot Statistics | Allgemeine Stats |
| 14430 | Spring Boot Observability | Detaillierte Metriken |

## Architektur

```
+------------------+     +------------+     +---------+
| Spring Boot App  |---->| Prometheus |---->| Grafana |
| (Port 8090)      |     | (Port 9090)|     | (Port 3000)
+------------------+     +------------+     +---------+
        |                      |
        v                      v
  /actuator/prometheus   Speichert Metriken
```

## Docker Compose Konfiguration

Die `docker-compose.yml` ist plattformunabhängig (Windows, Mac, Linux):

- Explizite Port-Mappings statt `network_mode: host`
- `host.docker.internal` für Zugriff auf Host-Anwendungen
- `extra_hosts` für Linux-Kompatibilität

## Troubleshooting

### Prometheus zeigt Target als "down"

1. Prüfen ob Spring Boot App läuft: http://localhost:8090/actuator/health
2. Prüfen ob Prometheus Endpoint erreichbar: http://localhost:8090/actuator/prometheus
3. In Prometheus Targets prüfen: http://localhost:9090/targets

### Grafana zeigt keine Daten

1. Datasource prüfen: Settings -> Data Sources -> Prometheus -> Test
2. Dashboard Zeitbereich anpassen (letzte 5 Minuten)
3. Traffic generieren mit `generate-traffic.bat` bzw. `./generate-traffic.sh` (im Hauptverzeichnis)

### Container starten nicht

```cmd
REM im Hauptverzeichnis ausführen
docker-compose -f complete-monitoring-stack\docker-compose.yml logs
```

## Production Checkliste

- [x] Health Checks konfiguriert
- [x] Metriken erfasst
- [x] Prometheus Integration
- [x] Grafana Dashboards
- [x] Alerts konfiguriert
- [x] Plattformunabhängige Docker-Konfiguration
