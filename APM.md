# Observability & Monitoring Tools für Spring Boot

## Was ist Observability?

**Observability** (Beobachtbarkeit) beschreibt die Fähigkeit, den internen Zustand eines Systems von außen zu verstehen. Sie basiert auf drei Säulen:

| Säule | Beschreibung | Spring Boot |
|-------|--------------|-------------|
| **Metrics** | Zahlen über Zeit (CPU, Memory, Requests/s) | Actuator + Micrometer |
| **Logs** | Textuelle Ereignisse | SLF4J + Logback |
| **Traces** | Verfolgung von Requests über Services | Spring Cloud Sleuth / Micrometer Tracing |

---

## Tool-Kategorien

### 1. Einstieg / Entwicklung

| Tool | Beschreibung | Aufwand |
|------|--------------|---------|
| **Spring Boot Admin** | Web-UI für Actuator-Endpoints | 5 Min Setup |
| **Actuator + Browser** | JSON direkt im Browser | 0 Min Setup |

**Spring Boot Admin** ist ideal für:
- Lokale Entwicklung
- Kleine Teams
- Trainings und Demos
- Schnellen Überblick

### 2. Open Source Stack (Produktion)

| Tool | Zweck | Aufwand |
|------|-------|---------|
| **Prometheus** | Metriken sammeln & speichern | Mittel |
| **Grafana** | Dashboards & Visualisierung | Mittel |
| **Alertmanager** | Benachrichtigungen (Email, Slack) | Mittel |
| **ELK Stack** | Log-Aggregation & Suche | Hoch |
| **Jaeger / Zipkin** | Distributed Tracing | Mittel |

**Typischer Stack:**
```
Spring Boot App
     |
     v
[Actuator /metrics] --> Prometheus --> Grafana --> Dashboard
[Logs] --> Logstash --> Elasticsearch --> Kibana
[Traces] --> Jaeger UI
```

### 3. Kommerzielle Lösungen (Enterprise)

| Tool | Beschreibung | Kosten |
|------|--------------|--------|
| **Datadog** | All-in-One SaaS | $$$ |
| **New Relic** | APM + Infrastructure | $$$ |
| **Dynatrace** | AI-gestützte Observability | $$$$ |
| **Splunk** | Log-Analyse + Monitoring | $$$$ |
| **AppDynamics** | APM (gehört zu Cisco) | $$$ |
| **AWS CloudWatch** | AWS-native Lösung | $ - $$ |
| **Azure Monitor** | Azure-native Lösung | $ - $$ |

---

## Vergleich: Spring Boot Admin vs. Prometheus/Grafana

| Kriterium | Spring Boot Admin | Prometheus + Grafana |
|-----------|-------------------|---------------------|
| **Setup-Zeit** | 5 Minuten | Stunden bis Tage |
| **Infrastruktur** | 1 JAR | 3-4 Container/Services |
| **Lernkurve** | Flach (alles Spring) | Steil (PromQL, Grafana) |
| **Skalierung** | 1-20 Services | 100+ Services |
| **Historische Daten** | Nein (nur Live) | Ja (Zeitreihen-DB) |
| **Alerting** | Basic | Sehr mächtig |
| **Custom Dashboards** | Nein | Unbegrenzt |
| **Log-Level ändern** | Ja (live!) | Nein |
| **Heap Dump** | Ja | Nein |
| **Thread Dump** | Ja | Nein |
| **Kosten** | Kostenlos | Kostenlos |

---

## Wann was verwenden?

```
Lernphase / Training
        |
        v
  Spring Boot Admin  <-- Du bist hier!
        |
        | (wenn mehr Services, mehr Daten, Alerting nötig)
        v
  Prometheus + Grafana
        |
        | (wenn Budget vorhanden, weniger Ops-Aufwand gewünscht)
        v
  Datadog / New Relic / Dynatrace
```

---

## Spring Boot Admin - Stärken

Was Spring Boot Admin kann, was Grafana NICHT kann:

1. **Log-Level zur Laufzeit ändern** - ohne Restart
2. **Heap Dump herunterladen** - für Memory-Analyse
3. **Thread Dump anzeigen** - für Deadlock-Analyse
4. **Spring Beans inspizieren** - welche Beans sind geladen?
5. **Environment Properties** - alle Konfigurationen sehen
6. **Scheduled Tasks** - welche Cron-Jobs laufen?
7. **HTTP Mappings** - alle REST-Endpoints auflisten

---

## Fazit

**Spring Boot Admin** ist kein "Prometheus für Arme" - es ist ein **spezialisiertes Tool für Spring Boot** mit eigenen Stärken.

Für den Einstieg in Observability ist es perfekt:
- Verstehen, WELCHE Metriken es gibt
- Verstehen, WARUM Monitoring wichtig ist
- Praktische Erfahrung OHNE Infrastruktur-Overhead

Der Schritt zu Prometheus/Grafana kommt später - dann weiß man bereits, worauf es ankommt.

---

## Links

- [Spring Boot Admin (GitHub)](https://github.com/codecentric/spring-boot-admin)
- [Spring Boot Actuator Docs](https://docs.spring.io/spring-boot/docs/current/reference/html/actuator.html)
- [Micrometer.io](https://micrometer.io/) - Metrics-Bibliothek hinter Actuator
- [Prometheus](https://prometheus.io/)
- [Grafana](https://grafana.com/)
