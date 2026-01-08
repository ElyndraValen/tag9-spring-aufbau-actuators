# Spring Boot Admin Server

Web-basierte Administrationsoberfläche für Spring Boot Anwendungen.
**Keine Docker-Installation erforderlich!**

## Was ist Spring Boot Admin?

Spring Boot Admin ist eine Open-Source Web-Anwendung zur Verwaltung und Überwachung
von Spring Boot Anwendungen. Es visualisiert die Actuator-Endpoints in einer
benutzerfreundlichen Oberfläche.

## Features

- **Health Status**: Übersicht aller registrierten Anwendungen
- **Metriken**: CPU, Memory, Threads als Graphen
- **Loggers**: Log-Level zur Laufzeit ändern
- **JVM**: Thread Dumps, Heap Dumps
- **Environment**: Alle Umgebungsvariablen und Properties
- **HTTP Traces**: Letzte HTTP-Requests

## Schnellstart

### 1. Admin Server starten

```bash
cd spring-boot-admin-server
mvn spring-boot:run
```

### 2. Browser öffnen

```
http://localhost:8888
```

Der Server zeigt zunächst keine Anwendungen an - das ist normal!

### 3. Client starten (in neuem Terminal)

```bash
cd spring-boot-admin-client
mvn spring-boot:run
```

Nach wenigen Sekunden erscheint der Client in der Admin UI.

## Konfiguration

### Port ändern

```properties
# application.properties
server.port=8888
```

### UI Titel anpassen

```properties
spring.boot.admin.ui.title=Mein Admin Dashboard
```

## Architektur

```
┌─────────────────────┐     ┌─────────────────────┐
│   Admin Server      │◄────│   Client App 1      │
│   (Port 8888)       │     │   (Port 8080)       │
│                     │     └─────────────────────┘
│   Web UI für        │
│   Monitoring        │     ┌─────────────────────┐
│                     │◄────│   Client App 2      │
└─────────────────────┘     │   (Port 8081)       │
                            └─────────────────────┘
```

## Wichtige Klassen

| Klasse | Beschreibung |
|--------|--------------|
| `AdminServerApplication` | Hauptklasse mit `@EnableAdminServer` |

## Dependencies

```xml
<dependency>
    <groupId>de.codecentric</groupId>
    <artifactId>spring-boot-admin-starter-server</artifactId>
    <version>3.2.0</version>
</dependency>
```

## Weiterführende Themen

- Security mit Spring Security
- Benachrichtigungen (Slack, Mail)
- Clustering für High Availability
