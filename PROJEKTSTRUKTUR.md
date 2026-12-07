# Projektstruktur: Tag 9 Spring Boot Actuator

```
tag9-spring-aufbau-actuators-main/      # git clone: tag9-spring-aufbau-actuators
│
├── pom.xml                              # Parent POM für alle Module
├── README.md                            # Haupt-Dokumentation
│
├── actuator-basics/                     # Modul 1: Grundlagen
│   ├── pom.xml
│   ├── README.md
│   └── src/main/
│       ├── java/de/javafleet/actuator/basics/
│       │   ├── ActuatorBasicsApplication.java      # Main Class
│       │   └── DemoController.java                  # Demo REST API
│       └── resources/
│           └── application.properties               # Actuator Config
│
├── custom-health-indicators/            # Modul 2: Custom Health Checks
│   ├── pom.xml
│   ├── README.md
│   └── src/main/
│       ├── java/de/javafleet/actuator/health/
│       │   ├── CustomHealthApplication.java
│       │   └── indicator/
│       │       ├── EmailServiceHealthIndicator.java    # Email Health Check
│       │       └── (ExternalApiHealthIndicator.java)   # API Health Check
│       └── resources/
│           └── application.properties
│
├── custom-metrics/                      # Modul 3: Custom Metriken
│   ├── pom.xml
│   ├── README.md
│   └── src/main/
│       ├── java/de/javafleet/actuator/metrics/
│       │   ├── CustomMetricsApplication.java
│       │   ├── service/
│       │   │   └── OrderService.java                   # Service mit Metriken
│       │   └── controller/
│       │       └── OrderController.java                # REST API
│       └── resources/
│           └── application.properties
│
├── prometheus-integration/              # Modul 4: Prometheus Setup
│   ├── pom.xml
│   ├── README.md
│   ├── docker/                          # Docker Configs (optional)
│   └── src/main/
│       ├── java/de/javafleet/actuator/prometheus/
│       │   └── PrometheusIntegrationApplication.java
│       └── resources/
│           └── application.properties
│
├── custom-actuator-endpoint/            # Modul 5: Custom Endpoints
│   ├── pom.xml
│   ├── README.md
│   └── src/main/
│       ├── java/de/javafleet/actuator/custom/
│       │   ├── CustomEndpointApplication.java
│       │   ├── endpoint/                           # Custom Endpoints
│       │   ├── tracker/                            # Query Tracker
│       │   └── aspect/                             # AOP Aspects
│       └── resources/
│           └── application.properties
│
└── complete-monitoring-stack/           # Modul 6: Production Stack
    ├── pom.xml
    ├── README.md
    ├── docker-compose.yml               # Kompletter Stack
    ├── docker/
    │   ├── prometheus/
    │   │   └── prometheus.yml           # Prometheus Config
    │   ├── grafana/
    │   │   ├── datasources/
    │   │   │   └── prometheus.yml       # Grafana Datasource
    │   │   └── dashboards/              # Dashboard Configs
    │   └── alertmanager/
    │       └── alertmanager.yml         # Alert Config
    └── src/main/
        ├── java/de/javafleet/actuator/complete/
        │   └── CompleteMonitoringApplication.java
        └── resources/
            └── application.properties
```

## Dateien pro Modul

### Modul 1: actuator-basics (8 Dateien)
- 1 POM
- 1 README
- 1 Main Application
- 1 Controller
- 1 application.properties
- 3 Test-Verzeichnisse

### Modul 2: custom-health-indicators (7+ Dateien)
- 1 POM
- 1 README
- 1 Main Application
- 2+ Health Indicators
- 1 application.properties

### Modul 3: custom-metrics (8 Dateien)
- 1 POM
- 1 README
- 1 Main Application
- 1 Service mit Metriken
- 1 Controller
- 1 application.properties

### Modul 4: prometheus-integration (7+ Dateien)
- 1 POM
- 1 README
- 1 Main Application
- 1 application.properties
- Optional: Docker Configs

### Modul 5: custom-actuator-endpoint (10+ Dateien)
- 1 POM
- 1 README
- 1 Main Application
- Custom Endpoint Classes
- AOP Aspect Classes
- Tracker/Repository Classes
- 1 application.properties

### Modul 6: complete-monitoring-stack (15+ Dateien)
- 1 POM
- 1 README
- 1 Main Application
- 1 docker-compose.yml
- Prometheus Config
- Grafana Configs
- Alertmanager Config
- 1 application.properties

## Gesamt

- **6 Module**
- **50+ Dateien**
- **6 lauffähige Spring Boot Apps**
- **1 Docker Compose Stack**
- **Vollständige Dokumentation in jedem Modul**

## Technologien

- **Spring Boot 3.2.0**
- **Java 17**
- **Maven**
- **Spring Boot Actuator**
- **Micrometer**
- **Prometheus**
- **Grafana**
- **Docker & Docker Compose**
- **H2 Database**
- **Spring Data JPA**
- **Spring AOP**

## Starte mit

```bash
cd actuator-basics
mvn spring-boot:run
```

Dann arbeite dich durch alle 6 Module! 🚀
