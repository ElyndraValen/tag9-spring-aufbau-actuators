# Modul 4: Prometheus Integration

## Was du hier lernst

- ✅ Prometheus Endpoint nutzen
- ✅ Prometheus aufsetzen
- ✅ Grafana Dashboard erstellen

## Schnellstart

```bash
cd prometheus-integration
mvn spring-boot:run
```

## Prometheus Endpoint

```bash
curl http://localhost:8080/actuator/prometheus
```

Dieser Endpoint liefert alle Metriken im Prometheus-Format!

## Docker Setup (Optional)

```bash
# Prometheus starten
docker run -d -p 9090:9090 --name prometheus prom/prometheus

# Grafana starten
docker run -d -p 3000:3000 --name grafana grafana/grafana
```

Dann:
- Prometheus: http://localhost:9090
- Grafana: http://localhost:3000 (admin/admin)

## Weiter mit Modul 5

```bash
cd ../custom-actuator-endpoint
```
