# Modul 2: Custom Health Indicators

## Was du hier lernst

- ✅ Eigene Health Indicators erstellen
- ✅ Health für externe Services prüfen
- ✅ Composite Health Status verstehen

## Schnellstart

```bash
cd custom-health-indicators
mvn spring-boot:run
```

## Health Check testen

```bash
curl http://localhost:8080/actuator/health
```

Du siehst dann deinen custom Email Service Health Check!

## Wichtige Klassen

- `EmailServiceHealthIndicator` - Prüft Email Service

## Weiter mit Modul 3

```bash
cd ../custom-metrics
```
