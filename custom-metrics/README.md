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

# Counter anschauen
curl http://localhost:8080/actuator/metrics/orders.created

# Timer anschauen
curl http://localhost:8080/actuator/metrics/orders.creation.duration
```

Im Prometheus-Format (`/actuator/prometheus`) heißen die beiden Metriken `orders_total` und `orders_creation_duration_seconds` - Prometheus reserviert die Endung `_created`, deshalb wird aus `orders.created` dort `orders_total`.

## Wichtige Klassen

- `OrderService` - Service mit Counter und Timer Metrik
- `OrderController` - REST API für Bestellungen

## Weiter mit Modul 4

```bash
cd ../prometheus-integration
```
