# Tag 9: Spring Boot Actuator - Installation & Schnellstart

## 📦 Was ist enthalten?

Dieses ZIP-Archiv enthält ein vollständiges Maven Parent-Projekt mit **6 aufeinander aufbauenden Modulen** zum Thema Spring Boot Actuator und Production Monitoring.

## 🎯 Module im Überblick

### **1. actuator-basics** (Stunden 1-2)
**Was du lernst:**
- Actuator Dependencies einbinden
- Standard Endpoints nutzen (/health, /info, /metrics)
- Actuator Konfiguration verstehen
- Health Details anzeigen

**Start:**
```bash
cd actuator-basics
mvn spring-boot:run
```

---

### **2. custom-health-indicators** (Stunde 3)
**Was du lernst:**
- Eigene Health Indicators erstellen
- Health für externe Services prüfen (Email, APIs)
- Composite Health Status verstehen

**Enthält:**
- `EmailServiceHealthIndicator.java`
- `ExternalApiHealthIndicator.java`

**Start:**
```bash
cd custom-health-indicators
mvn spring-boot:run
curl http://localhost:8080/actuator/health
```

---

### **3. custom-metrics** (Stunde 4)
**Was du lernst:**
- Counter Metriken erstellen
- Timer Metriken für Performance-Messung
- Metriken mit Tags versehen
- Micrometer API nutzen

**Enthält:**
- `OrderService.java` mit Counter Metrik
- `OrderController.java` REST API

**Start:**
```bash
cd custom-metrics
mvn spring-boot:run

# Bestellung erstellen (erhöht Counter)
curl -X POST http://localhost:8080/api/orders

# Metrik anschauen
curl http://localhost:8080/actuator/metrics/orders.created
```

---

### **4. prometheus-integration** (Stunden 5-6)
**Was du lernst:**
- Prometheus Endpoint aktivieren
- Prometheus Server aufsetzen
- Grafana Dashboard erstellen
- Metriken visualisieren

**Start:**
```bash
cd prometheus-integration
mvn spring-boot:run

# Prometheus Format testen
curl http://localhost:8080/actuator/prometheus
```

**Optional mit Docker:**
```bash
docker run -d -p 9090:9090 --name prometheus prom/prometheus
docker run -d -p 3000:3000 --name grafana grafana/grafana

# Prometheus: http://localhost:9090
# Grafana: http://localhost:3000 (admin/admin)
```

---

### **5. custom-actuator-endpoint** (Stunde 7)
**Was du lernst:**
- Eigene Actuator Endpoints erstellen
- AOP für Cross-Cutting Concerns
- Database Query Tracking implementieren
- Performance-Monitoring

**Start:**
```bash
cd custom-actuator-endpoint
mvn spring-boot:run

# Ein paar Queries erzeugen
curl -X POST http://localhost:8080/api/notes
curl http://localhost:8080/api/notes

# Custom Endpoint testen
curl http://localhost:8080/actuator/database-queries
```

---

### **6. complete-monitoring-stack** (Stunde 8)
**Was du lernst:**
- Production-ready Monitoring Stack
- Docker Compose mit Prometheus, Grafana, Alertmanager
- Security für Actuator Endpoints
- Alert Rules konfigurieren

**Enthält:**
- Docker Compose Setup
- Prometheus Konfiguration
- Grafana Datasource
- Alertmanager Config

**Start:**
```bash
cd complete-monitoring-stack

# Docker Stack starten
docker-compose up -d

# App starten
mvn spring-boot:run
```

**Services:**
- **App**: http://localhost:8090/actuator (Port 8090!)
- **Prometheus**: http://localhost:9090
- **Grafana**: http://localhost:3000 (admin/admin)
- **Alertmanager**: http://localhost:9093

---

## 🚀 Schnellstart

### Voraussetzungen

- **Java 17** oder höher
- **Maven 3.8+**
- **Docker & Docker Compose** - nur für Prometheus, Grafana, Alertmanager (Modul 6, optional Modul 4); alle Spring-Boot-Apps laufen ohne Docker
- **IDE** deiner Wahl (IntelliJ IDEA empfohlen)

### Installation

1. **ZIP entpacken:**
```bash
unzip tag9-spring-aufbau-actuators-main.zip
cd tag9-spring-aufbau-actuators-main   # bei git clone: tag9-spring-aufbau-actuators
```

2. **Alle Module bauen:**
```bash
mvn clean install
```

3. **Erstes Modul starten:**
```bash
cd actuator-basics
mvn spring-boot:run
```

4. **Testen:**
```bash
curl http://localhost:8080/actuator/health
curl http://localhost:8080/actuator/info
curl http://localhost:8080/actuator/metrics
```

---

## 📚 Empfohlener Lernpfad (8 Stunden)

### **Stunde 1-2: Grundlagen verstehen**
→ Modul 1: `actuator-basics`

**Aufgaben:**
- [ ] Actuator Dependencies verstehen
- [ ] Alle Standard-Endpoints testen
- [ ] application.properties Konfiguration durchgehen
- [ ] Health Details analysieren

### **Stunde 3: Custom Health Checks**
→ Modul 2: `custom-health-indicators`

**Aufgaben:**
- [ ] Email Service Health Indicator analysieren
- [ ] Eigenen Health Indicator für DB erstellen
- [ ] Health Status verstehen (UP, DOWN, etc.)

### **Stunde 4: Custom Metriken**
→ Modul 3: `custom-metrics`

**Aufgaben:**
- [ ] Counter Metrik verstehen
- [ ] Eigenen Timer erstellen
- [ ] Tags für Metriken hinzufügen
- [ ] Metriken über /metrics abrufen

### **Stunde 5-6: Monitoring Stack**
→ Modul 4: `prometheus-integration`

**Aufgaben:**
- [ ] Prometheus Endpoint testen
- [ ] Prometheus mit Docker starten
- [ ] Grafana Dashboard erstellen
- [ ] Erste Visualisierungen bauen

### **Stunde 7: Custom Endpoints**
→ Modul 5: `custom-actuator-endpoint`

**Aufgaben:**
- [ ] Custom Endpoint Code analysieren
- [ ] AOP Aspect verstehen
- [ ] Eigenen Endpoint erstellen

### **Stunde 8: Production Setup**
→ Modul 6: `complete-monitoring-stack`

**Aufgaben:**
- [ ] Docker Compose Stack starten
- [ ] Alle Services testen
- [ ] Alert Rules konfigurieren
- [ ] Security Setup verstehen

---

## 🔧 Wichtige Befehle

### Maven

```bash
# Alle Module bauen
mvn clean install

# Einzelnes Modul bauen
cd actuator-basics
mvn clean package

# App starten
mvn spring-boot:run

# Tests ausführen
mvn test
```

### Actuator Endpoints testen

```bash
# Alle Endpoints anzeigen
curl http://localhost:8080/actuator

# Health Check
curl http://localhost:8080/actuator/health | jq

# Metriken
curl http://localhost:8080/actuator/metrics | jq

# Spezifische Metrik
curl http://localhost:8080/actuator/metrics/jvm.memory.used | jq

# Prometheus Format
curl http://localhost:8080/actuator/prometheus
```

### Docker

```bash
# Im Ordner complete-monitoring-stack ausführen!
# Stack starten
docker-compose up -d

# Logs anschauen
docker-compose logs -f

# Stack stoppen
docker-compose down

# Mit Volumes löschen
docker-compose down -v
```

---

## 💡 Tipps & Tricks

### IDE Setup

**IntelliJ IDEA:**
1. Öffne das Parent-Projekt
2. Maven → Reload All Maven Projects
3. Starte einzelne Module über die Run-Konfiguration

**VS Code:**
1. Installiere "Extension Pack for Java"
2. Öffne das Parent-Projekt
3. Nutze "Spring Boot Dashboard"

### Debugging

```bash
# Mit Debug-Port starten
mvn spring-boot:run -Dspring-boot.run.jvmArguments="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=n,address=5005"

# In IDE: Remote Debug Konfiguration auf Port 5005
```

### Performance

```bash
# Mit mehr Memory starten
mvn spring-boot:run -Dspring-boot.run.jvmArguments="-Xmx1024m"
```

---

## 🐛 Troubleshooting

### Port bereits belegt

**Problem:** `Port 8080 is already in use`

**Lösung:**
```bash
# Prozess finden und töten
lsof -i :8080
kill -9 <PID>

# Oder anderen Port nutzen
mvn spring-boot:run -Dspring-boot.run.arguments=--server.port=8081
```

### Maven Build Fehler

**Problem:** Dependencies können nicht geladen werden

**Lösung:**
```bash
# Maven Cache löschen
mvn dependency:purge-local-repository

# Neu bauen
mvn clean install -U
```

### Docker Probleme

**Problem:** Container starten nicht

**Lösung:**
```bash
# Logs prüfen
docker-compose logs

# Container neustarten
docker-compose restart

# Alles neu bauen
docker-compose down -v
docker-compose up -d --build
```

### H2 Database Fehler

**Problem:** Database Connection Fehler

**Lösung:**
```bash
# H2 Console öffnen: http://localhost:8080/h2-console
# URL: jdbc:h2:mem:testdb
# Username: sa
# Password: (leer)
```

---

## 📖 Weitere Ressourcen

### Offizielle Dokumentation

- **Spring Boot Actuator**: https://docs.spring.io/spring-boot/docs/current/reference/html/actuator.html
- **Micrometer**: https://micrometer.io/docs
- **Prometheus**: https://prometheus.io/docs/
- **Grafana**: https://grafana.com/docs/

### Tutorials

- [Spring Boot Actuator Guide](https://spring.io/guides/gs/actuator-service/)
- [Prometheus Getting Started](https://prometheus.io/docs/prometheus/latest/getting_started/)
- [Grafana Dashboards](https://grafana.com/docs/grafana/latest/dashboards/)

---

## ✅ Lernziele Checkliste

Nach Durcharbeiten aller Module kannst du:

- [ ] Actuator Dependencies hinzufügen und konfigurieren
- [ ] Standard Actuator Endpoints nutzen
- [ ] Custom Health Indicators implementieren
- [ ] Eigene Metriken mit Micrometer erfassen
- [ ] Prometheus für Metriken-Collection einrichten
- [ ] Grafana Dashboards erstellen
- [ ] Custom Actuator Endpoints bauen
- [ ] AOP für Cross-Cutting Concerns nutzen
- [ ] Production Monitoring Stack deployen
- [ ] Alerts für kritische Metriken konfigurieren
- [ ] Actuator Endpoints absichern

---

## 📞 Support & Feedback

**Bei Problemen oder Fragen:**

1. Schaue im jeweiligen Modul-README nach
2. Prüfe die Kommentare im Code
3. Lese die application.properties Konfiguration

**Kontakt:**  
elyndra@java-developer.online

---

**Viel Erfolg beim Lernen! 🚀**

*Keep coding, keep learning!* 💙

---

**Java Fleet Systems Consulting**  
*Spring Boot Aufbau - Tag 9 von 10*  
Version 1.0.0 | Stand: 22.10.2025
