# Tag 9: Spring Boot Actuator - Production Monitoring

**Spring Boot Aufbau - Tag 9 von 10**  
*Von Elyndra Valen, Senior Entwicklerin bei Java Fleet Systems Consulting*

## 📋 Übersicht

Dieses Maven Parent-Projekt enthält alle Beispiele und Übungen aus Tag 9 des Spring Boot Aufbau Kurses. Du lernst, wie du production-ready Monitoring mit Spring Boot Actuator aufbaust.

## 🎯 Was du heute lernst

- ✅ Actuator Endpoints verstehen und konfigurieren
- ✅ Custom Health Indicators erstellen
- ✅ Eigene Metriken mit Micrometer erfassen
- ✅ Prometheus Integration aufbauen
- ✅ Grafana Dashboard für Monitoring erstellen
- ✅ Production-ready Observability implementieren

## 📦 Module

Dieses Projekt besteht aus 8 Modulen: 6 Lern-Modulen, die aufeinander aufbauen, plus Spring Boot Admin (Server + Client, siehe `QUICKSTART-MONITORING.md`).

**Wichtig:** Jedes Modul ist eine eigene Anwendung und wird in seinem Ordner gestartet (`cd <modul>` und `mvn spring-boot:run`). Im Hauptverzeichnis funktioniert `mvn spring-boot:run` nicht - dort liegt nur das Parent-POM. Die Module 1-5 und der Admin-Client nutzen alle Port 8080: immer nur eines davon gleichzeitig starten.

### 1. actuator-basics
**Grundlegendes Actuator Setup**
- Actuator Dependencies
- Standard Endpoints (/health, /info, /metrics)
- Actuator Konfiguration
- Health Details anzeigen

👉 **Start hier!** Das ist die Basis für alle anderen Module.

### 2. custom-health-indicators
**Custom Health Checks**
- Email Service Health Indicator
- Composite Health Status

### 3. custom-metrics
**Eigene Metriken mit Micrometer**
- Counter Metriken
- Timer Metriken für Performance
- Metriken mit Tags

### 4. prometheus-integration
**Prometheus & Grafana Setup**
- Prometheus Endpoint
- Prometheus Konfiguration
- Grafana Dashboard
- Metriken visualisieren

### 5. custom-actuator-endpoint
**Custom Actuator Endpoint**
- Database Query Tracking
- AOP Aspect für Performance
- Custom Endpoint Implementation
- Slow Query Detection

### 6. complete-monitoring-stack
**Production-Ready Monitoring**
- Vollständiger Stack mit Docker Compose
- Prometheus + Grafana + Alertmanager
- App läuft auf Port 8090 (nicht 8080!)

## 🚀 Schnellstart

### Voraussetzungen

- Java 17 oder höher
- Maven 3.8+
- Docker & Docker Compose - nur für Prometheus, Grafana und Alertmanager (Modul 6, optional in Modul 4). Alle Spring-Boot-Apps laufen ohne Docker.
- IDE deiner Wahl (IntelliJ IDEA, Eclipse, VS Code)

### Alle Module bauen

```bash
# In das Hauptverzeichnis wechseln
# (GitHub-ZIP: tag9-spring-aufbau-actuators-main, git clone: tag9-spring-aufbau-actuators)
cd tag9-spring-aufbau-actuators-main

# Alle Module bauen
mvn clean install
```

### Einzelnes Modul starten

```bash
# In das gewünschte Modul wechseln
cd actuator-basics

# Modul starten
mvn spring-boot:run
```

### Mit Docker (Modul 6: Prometheus + Grafana + Alertmanager)

```bash
# Die docker-compose.yml liegt im Modul complete-monitoring-stack, nicht im Hauptverzeichnis
cd complete-monitoring-stack

# Docker Compose starten
docker-compose up -d

# App starten
mvn spring-boot:run

# Services öffnen:
# App: http://localhost:8090/actuator
# Prometheus: http://localhost:9090
# Grafana: http://localhost:3000 (admin/admin)
```

## 📚 Lernpfad

Arbeite die Module in dieser Reihenfolge durch:

1. **Stunde 1-2**: `actuator-basics` - Verstehe die Grundlagen
2. **Stunde 3**: `custom-health-indicators` - Erstelle eigene Health Checks
3. **Stunde 4**: `custom-metrics` - Erfasse eigene Metriken
4. **Stunde 5-6**: `prometheus-integration` - Baue Monitoring auf
5. **Stunde 7**: `custom-actuator-endpoint` - Erstelle Custom Endpoints
6. **Stunde 8**: `complete-monitoring-stack` - Deploye Production Stack

## 💡 Wichtige Actuator Endpoints

Alle Module stellen folgende Endpoints bereit (Port 8080 bei den Modulen 1-5, **Port 8090** bei `complete-monitoring-stack`):

```bash
# Health Check
curl http://localhost:8080/actuator/health

# Alle Metriken
curl http://localhost:8080/actuator/metrics

# Info Endpoint
curl http://localhost:8080/actuator/info

# Prometheus Format (Module 3-6)
curl http://localhost:8080/actuator/prometheus

# Alle verfügbaren Endpoints
curl http://localhost:8080/actuator
```

## 🔧 Konfiguration

Jedes Modul hat seine eigene `application.properties` mit detaillierten Kommentaren. Schaue dir diese an, um die Konfiguration zu verstehen!

**Wichtigste Properties:**

```properties
# Endpoints aktivieren
management.endpoints.web.exposure.include=health,info,metrics,prometheus

# Health Details zeigen
management.endpoint.health.show-details=always

# Info Endpoint
management.info.env.enabled=true
info.app.name=Deine App
info.app.version=1.0.0
```

## 🐛 Troubleshooting

### Port bereits belegt

```bash
# Finde Prozess auf Port 8080
lsof -i :8080

# Töte Prozess
kill -9 <PID>

# Oder starte auf einem anderen Port
mvn spring-boot:run -Dspring-boot.run.arguments=--server.port=8081
```

### Docker Probleme

```bash
# Im Ordner complete-monitoring-stack ausführen!
# Logs anschauen
docker-compose logs -f

# Container neustarten
docker-compose restart

# Alles neu bauen
docker-compose down -v
docker-compose up -d --build
```

### Maven Build Fehler

```bash
# Cache löschen
mvn clean

# Dependencies neu laden
mvn dependency:purge-local-repository

# Komplett neu bauen
mvn clean install -U
```

## 📖 Weitere Ressourcen

- **Blogbeitrag**: [Kompletter Tag 9 Artikel](#)
- **Spring Boot Actuator Docs**: https://docs.spring.io/spring-boot/docs/current/reference/html/actuator.html
- **Micrometer Docs**: https://micrometer.io/docs
- **Prometheus Docs**: https://prometheus.io/docs/
- **Grafana Docs**: https://grafana.com/docs/

## ❓ FAQ

**Q: Welches Modul soll ich zuerst anschauen?**  
A: Start mit `actuator-basics`! Die Module bauen aufeinander auf.

**Q: Brauche ich Docker für alle Module?**  
A: Nein! Alle Spring-Boot-Apps (auch Modul 4-6 und Spring Boot Admin) starten ohne Docker. Docker brauchst du nur, wenn du Prometheus, Grafana und Alertmanager dazu starten willst (Modul 6, optional Modul 4).

**Q: Kann ich die Module unabhängig voneinander nutzen?**  
A: Ja! Jedes Modul ist eigenständig lauffähig und hat sein eigenes README.

**Q: Wie teste ich die Actuator Endpoints?**  
A: Mit `curl`, Postman oder einfach im Browser. Alle URLs sind im jeweiligen Modul-README.

## 🎯 Lernziele Checkliste

Nach Durcharbeiten aller Module kannst du:

- [ ] Actuator Dependencies hinzufügen und konfigurieren
- [ ] Standard Endpoints nutzen (/health, /metrics, /info)
- [ ] Custom Health Indicators implementieren
- [ ] Eigene Metriken mit Micrometer erfassen
- [ ] Prometheus für Metriken-Collection einrichten
- [ ] Grafana Dashboards erstellen
- [ ] Custom Actuator Endpoints bauen
- [ ] AOP für Cross-Cutting Concerns nutzen
- [ ] Production Monitoring Stack deployen
- [ ] Alerts für kritische Metriken konfigurieren

## 📞 Support

**Probleme oder Fragen?**
- Schaue im jeweiligen Modul-README nach
- Lese die Kommentare im Code
- Prüfe die application.properties Konfiguration

**Kontakt:**  
elyndra@java-developer.online

---

**Viel Erfolg beim Lernen! 🚀**

*Keep coding, keep learning!* 💙

---

**Tags:** #SpringBoot #Actuator #Monitoring #Prometheus #Grafana #Micrometer #Production
