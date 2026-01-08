# Modul 1: Actuator Basics

## 📋 Was du hier lernst

In diesem Modul lernst du die Grundlagen von Spring Boot Actuator kennen:

- ✅ Actuator Dependencies einbinden
- ✅ Standard Actuator Endpoints verstehen
- ✅ Health Checks konfigurieren
- ✅ Info Endpoint nutzen
- ✅ Metriken abrufen
- ✅ Actuator sicher konfigurieren

## 🚀 Schnellstart

### App starten

```bash
# In dieses Verzeichnis wechseln
cd actuator-basics

# App starten
mvn spring-boot:run
```

### Actuator Endpoints testen

Öffne deinen Browser oder nutze `curl`:

```bash
# 1. Alle verfügbaren Endpoints anzeigen
curl http://localhost:8080/actuator

# 2. Health Check - Ist die App gesund?
curl http://localhost:8080/actuator/health

# 3. Info - Informationen über die App
curl http://localhost:8080/actuator/info

# 4. Metrics - Liste aller verfügbaren Metriken
curl http://localhost:8080/actuator/metrics

# 5. Spezifische Metrik abfragen (z.B. JVM Memory)
curl http://localhost:8080/actuator/metrics/jvm.memory.used

# 6. Environment - Zeigt Config Properties
curl http://localhost:8080/actuator/env

# 7. Loggers - Zeigt Log-Level
curl http://localhost:8080/actuator/loggers
```

### Demo Endpoint testen

```bash
# Demo Endpoint aufrufen
curl http://localhost:8080/api/demo

# Stats anzeigen
curl http://localhost:8080/api/stats
```

## 📚 Die wichtigsten Actuator Endpoints

### `/actuator/health` - Health Check

**Was macht er?**
Zeigt den Gesundheitszustand deiner App an. Wird von Load-Balancern, Kubernetes, Docker Swarm genutzt um zu entscheiden: "Ist diese Instanz gesund?"

**Response:**
```json
{
  "status": "UP",
  "components": {
    "db": {
      "status": "UP",
      "details": {
        "database": "H2",
        "validationQuery": "isValid()"
      }
    },
    "diskSpace": {
      "status": "UP",
      "details": {
        "total": 499963174912,
        "free": 198831255552,
        "threshold": 10485760
      }
    },
    "ping": {
      "status": "UP"
    }
  }
}
```

**Status-Werte:**
- `UP` - Alles läuft perfekt
- `DOWN` - Ein kritisches System ist ausgefallen
- `OUT_OF_SERVICE` - Temporär nicht verfügbar
- `UNKNOWN` - Status kann nicht ermittelt werden

### `/actuator/info` - App Informationen

**Was macht er?**
Zeigt Informationen über deine App an (Version, Name, Build-Info, etc.)

**Response:**
```json
{
  "app": {
    "name": "Actuator Basics",
    "version": "1.0.0",
    "description": "Grundlegendes Actuator Setup",
    "author": "Elyndra Valen",
    "contact": "elyndra@java-developer.online"
  }
}
```

### `/actuator/metrics` - Metriken

**Was macht er?**
Zeigt alle verfügbaren Metriken an. Du kannst dann spezifische Metriken abfragen.

**Wichtige Metriken:**
- `jvm.memory.used` - Verwendeter JVM Memory
- `jvm.memory.max` - Maximaler JVM Memory
- `system.cpu.usage` - CPU Auslastung
- `http.server.requests` - HTTP Request Statistiken
- `jdbc.connections.active` - Aktive DB-Connections

**Beispiel - Memory abfragen:**
```bash
curl http://localhost:8080/actuator/metrics/jvm.memory.used
```

Response:
```json
{
  "name": "jvm.memory.used",
  "measurements": [
    {
      "statistic": "VALUE",
      "value": 156789123
    }
  ],
  "availableTags": [
    {
      "tag": "area",
      "values": ["heap", "nonheap"]
    }
  ]
}
```

### `/actuator/env` - Environment Properties

**Was macht er?**
Zeigt alle Environment-Properties und ihre Werte an.

**⚠️ VORSICHT:** Enthält sensitive Daten! In Production absichern!

### `/actuator/loggers` - Log-Level

**Was macht er?**
Zeigt alle Logger und ihre aktuellen Log-Level an.

**Du kannst sogar Log-Level zur Laufzeit ändern:**
```bash
# Log-Level auf DEBUG setzen
curl -X POST http://localhost:8080/actuator/loggers/de.javafleet \
  -H "Content-Type: application/json" \
  -d '{"configuredLevel": "DEBUG"}'
```

## 🔧 Konfiguration verstehen

### `application.properties` Wichtige Settings

```properties
# Welche Endpoints aktivieren?
management.endpoints.web.exposure.include=health,info,metrics

# Health Details zeigen?
management.endpoint.health.show-details=always

# Info Endpoint aktivieren
management.info.env.enabled=true
```

### Security Hinweise

**⚠️ IN DEVELOPMENT:**
- Alle Endpoints aktivieren ist okay
- `show-details=always` ist okay

**⚠️ IN PRODUCTION:**
- Nur nötige Endpoints aktivieren!
- `show-details=when-authorized` nutzen
- Spring Security für Actuator einrichten
- Separaten Port für Actuator erwägen

**Beispiel für Production:**
```properties
# Nur Health und Metrics öffentlich
management.endpoints.web.exposure.include=health,metrics,prometheus

# Details nur für Authentifizierte
management.endpoint.health.show-details=when-authorized

# Separater Port für Actuator
management.server.port=9090
```

## 💡 Was passiert unter der Haube?

### Health Checks

Actuator registriert automatisch **Health Indicators** für:
- **Database** - Prüft DB-Connection
- **DiskSpace** - Prüft freien Speicherplatz
- **Ping** - Einfacher Ping-Test

Du kannst auch **eigene Health Indicators** erstellen (siehe Modul 2)!

### Metriken

Actuator nutzt **Micrometer** für Metriken. Micrometer ist wie SLF4J für Logging - eine Abstraction-Layer für Monitoring-Systeme.

**Micrometer unterstützt:**
- Prometheus
- Grafana
- InfluxDB
- DataDog
- New Relic
- Und viele mehr!

## 🎯 Übungen

### Übung 1: Erkunde die Endpoints (15 Min)

1. Starte die App
2. Rufe alle Actuator Endpoints auf
3. Schaue dir die Responses genau an
4. Notiere interessante Metriken

### Übung 2: Health Details verstehen (10 Min)

1. Schaue dir `/actuator/health` an
2. Identifiziere alle Health Components
3. Was bedeuten die Details bei DiskSpace?
4. Teste: Was passiert, wenn du `show-details=never` setzt?

### Übung 3: Metriken analysieren (15 Min)

1. Rufe `/actuator/metrics` auf
2. Wähle 5 interessante Metriken aus
3. Frage jede Metrik einzeln ab
4. Verstehe die Werte und Tags

### Übung 4: Request Counter (20 Min)

1. Rufe `/api/demo` mehrmals auf
2. Schaue dir `http.server.requests` Metrik an
3. Wie oft wurde der Endpoint aufgerufen?
4. Was bedeutet der `uri` Tag?

**Tipp:**
```bash
# Request Metrik mit Filter
curl "http://localhost:8080/actuator/metrics/http.server.requests?tag=uri:/api/demo"
```

### Übung 5: Log-Level ändern (10 Min)

1. Schaue aktuelle Log-Level an: `/actuator/loggers`
2. Ändere den Log-Level für `de.javafleet` auf DEBUG
3. Prüfe ob es funktioniert hat
4. Setze zurück auf INFO

## 🐛 Troubleshooting

### "Endpoint not found" Fehler

**Problem:** `/actuator/metrics` gibt 404

**Lösung:**
```properties
# Endpoint explizit aktivieren
management.endpoints.web.exposure.include=health,info,metrics
```

### Health zeigt keine Details

**Problem:** `/actuator/health` zeigt nur `{"status": "UP"}`

**Lösung:**
```properties
# Details aktivieren
management.endpoint.health.show-details=always
```

### Port bereits belegt

**Problem:** `Port 8080 is already in use`

**Lösung:**
```bash
# Finde Prozess
lsof -i :8080

# Töte Prozess
kill -9 <PID>

# Oder nutze anderen Port
server.port=8081
```

## 📖 Weiterführende Links

- [Spring Boot Actuator Docs](https://docs.spring.io/spring-boot/docs/current/reference/html/actuator.html)
- [Micrometer Docs](https://micrometer.io/docs)
- [Production-Ready Features](https://docs.spring.io/spring-boot/docs/current/reference/html/actuator.html#actuator.endpoints)

## ➡️ Nächster Schritt

Wenn du die Basics verstanden hast, gehe weiter zu:

**Modul 2: Custom Health Indicators**

Dort lernst du, wie du eigene Health Checks für externe Services erstellen kannst!

---

**Viel Erfolg! 🚀**

*Bei Fragen: elyndra@java-developer.online*
