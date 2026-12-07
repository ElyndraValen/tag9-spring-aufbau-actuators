# Quick Start Guide - Tag 9 Spring Boot Actuator

## ⚡ In 5 Minuten loslegen!

### 1️⃣ Entpacken

```bash
unzip tag9-spring-aufbau-actuators-main.zip
cd tag9-spring-aufbau-actuators-main   # bei git clone: tag9-spring-aufbau-actuators
```

### 2️⃣ Bauen

```bash
mvn clean install
```

*Dauert ca. 2-3 Minuten beim ersten Mal (Dependencies werden geladen)*

### 3️⃣ Erstes Modul starten

```bash
cd actuator-basics
mvn spring-boot:run
```

### 4️⃣ Testen

Öffne einen neuen Terminal:

```bash
# Health Check
curl http://localhost:8080/actuator/health

# Erwartete Response:
# {"status":"UP","components":{"db":{"status":"UP"},...}}

# Alle Endpoints
curl http://localhost:8080/actuator

# Info
curl http://localhost:8080/actuator/info

# Metriken
curl http://localhost:8080/actuator/metrics
```

## 🎯 Was als Nächstes?

### Option A: Systematisch lernen (empfohlen)
Arbeite alle 6 Module nacheinander durch:
1. actuator-basics
2. custom-health-indicators
3. custom-metrics
4. prometheus-integration
5. custom-actuator-endpoint
6. complete-monitoring-stack

**Siehe:** `INSTALLATIONSANLEITUNG.md` für den kompletten 8-Stunden-Plan

### Option B: Direkt zum Production Stack
Wenn du schnell ein komplettes Monitoring-Setup sehen willst:

```bash
cd complete-monitoring-stack
docker-compose up -d
mvn spring-boot:run
```

Dann öffne:
- **App:** http://localhost:8090/actuator (Port 8090!)
- **Prometheus:** http://localhost:9090
- **Grafana:** http://localhost:3000 (admin/admin)

## 📚 Wichtige Endpoints

```bash
# Health
http://localhost:8080/actuator/health

# Metrics
http://localhost:8080/actuator/metrics

# Prometheus Format (Module 3-6)
http://localhost:8080/actuator/prometheus

# Info
http://localhost:8080/actuator/info
```

## 🔧 Häufige Befehle

```bash
# App stoppen
Strg+C

# Anderen Port nutzen
mvn spring-boot:run -Dspring-boot.run.arguments=--server.port=8081

# Mit mehr Memory
mvn spring-boot:run -Dspring-boot.run.jvmArguments="-Xmx1024m"

# Docker Stack stoppen
docker-compose down   # im Ordner complete-monitoring-stack
```

## ❓ Probleme?

### Port 8080 belegt?
```bash
lsof -i :8080
kill -9 <PID>
```

### Maven Fehler?
```bash
mvn clean install -U
```

### Mehr Hilfe?
Siehe `INSTALLATIONSANLEITUNG.md` für detailliertes Troubleshooting!

## 📖 Dokumentation

- **INSTALLATIONSANLEITUNG.md** - Komplette Anleitung mit allen Modulen
- **PROJEKTSTRUKTUR.md** - Überblick über alle Dateien
- **README.md** im Root - Haupt-Dokumentation
- **README.md** in jedem Modul - Modul-spezifische Infos

---

**Los geht's! Viel Spaß beim Lernen! 🚀**

*Java Fleet Systems Consulting - Spring Boot Aufbau Tag 9*
