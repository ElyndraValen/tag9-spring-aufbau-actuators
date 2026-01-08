# Modul 3: Custom Metrics

## Was du hier lernst

- ✅ Counter Metriken erstellen
- ✅ Timer Metriken für Performance
- ✅ Metriken mit Tags versehen

## Schnellstart

```bash
cd custom-metrics
mvn spring-boot:run
```

## Metriken testen

```bash
# Bestelling erstellen (erhöht Counter)
curl -X POST http://localhost:8080/api/orders

# Metrik anschauen
curl http://localhost:8080/actuator/metrics/orders.created
```

## Wichtige Klassen

- `OrderService` - Service mit Counter Metrik
- `OrderController` - REST API für Bestellungen

## Weiter mit Modul 4

```bash
cd ../prometheus-integration
```
