# Spring Boot Admin Client

Demo-Anwendung die sich beim Admin Server registriert und alle Actuator-Features zeigt.

## Voraussetzungen

**Der Admin Server muss zuerst gestartet werden!**

```bash
cd ../spring-boot-admin-server
mvn spring-boot:run
```

## Schnellstart

### 1. Client starten

```bash
cd spring-boot-admin-client
mvn spring-boot:run
```

### 2. Admin UI öffnen

```
http://localhost:8888
```

Der Client erscheint automatisch in der Übersicht.

## Demo Endpoints

Die Anwendung bietet mehrere Endpoints zum Testen:

### Hello Endpoint
```bash
curl http://localhost:8080/api/hello
curl http://localhost:8080/api/hello?name=JavaFleet
```

### Log-Level Demo
```bash
curl http://localhost:8080/api/logs
```
Schreibt Logs in verschiedenen Leveln. Ändere dann in der Admin UI
unter "Loggers" den Level für `de.javafleet` auf `TRACE`.

### Last-Simulation
```bash
curl http://localhost:8080/api/load
curl http://localhost:8080/api/load?iterations=500
```
Erzeugt CPU-Last. Beobachte die Metriken in der Admin UI.

### Status
```bash
curl http://localhost:8080/api/status
```

## Was du in der Admin UI siehst

### Details Tab
- Application Info
- JVM Info
- Process Info

### Metrics Tab
- `jvm.memory.used` - Speicherverbrauch
- `jvm.threads.live` - Aktive Threads
- `http.server.requests` - HTTP Request Statistiken
- `system.cpu.usage` - CPU Auslastung

### Loggers Tab
- Alle Logger der Anwendung
- Log-Level können live geändert werden!

### Health Tab
- Actuator Health Status
- Custom Health Indicator (mit simulierten Warnungen)

## Konfiguration

### Admin Server URL

```properties
# Verbindung zum Admin Server
spring.boot.admin.client.url=http://localhost:8888
```

### Alle Actuator Endpoints freigeben

```properties
# Alle Endpoints exponieren
management.endpoints.web.exposure.include=*

# Health Details anzeigen
management.endpoint.health.show-details=always
```

## Code Highlights

### Custom Health Indicator

```java
@Component
public class CustomHealthIndicator implements HealthIndicator {

    @Override
    public Health health() {
        // Eigene Health-Logik
        return Health.up()
                .withDetail("service", "Custom Demo Service")
                .build();
    }
}
```

### Info Properties

```properties
info.app.name=Spring Boot Admin Client Demo
info.schulung.tag=Tag 9 - Spring Boot Actuator
```

## Übungen

1. **Log-Level ändern**: Ändere den Log-Level für `de.javafleet` in der Admin UI
2. **Metriken beobachten**: Rufe `/api/load` mehrmals auf und beobachte die CPU-Metrik
3. **Health Status**: Rufe die Anwendung mehrfach auf bis ein WARNING oder DOWN erscheint
4. **Thread Dump**: Erstelle einen Thread Dump über die Admin UI

## H2 Console

Die In-Memory Datenbank kann unter folgendem Link eingesehen werden:

```
http://localhost:8080/h2-console
```

- JDBC URL: `jdbc:h2:mem:demodb`
- User: `sa`
- Password: (leer)
