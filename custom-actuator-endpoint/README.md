# Modul 5: Custom Actuator Endpoint

## Was du hier lernst

- ✅ Eigene Actuator Endpoints erstellen
- ✅ AOP für Cross-Cutting Concerns
- ✅ Database Query Tracking

## Schnellstart

```bash
cd custom-actuator-endpoint
mvn spring-boot:run
```

## Custom Endpoint testen

```bash
# Ein paar Queries erzeugen (direkt nach dem Start ist die Statistik leer)
curl -X POST http://localhost:8080/api/notes
curl http://localhost:8080/api/notes

# Alle Query-Statistiken
curl http://localhost:8080/actuator/database-queries

# Nur ein Repository
curl http://localhost:8080/actuator/database-queries/NoteRepository

# Statistiken zurücksetzen
curl -X DELETE http://localhost:8080/actuator/database-queries
```

Zeigt alle getrackten Database Queries!

## Wichtige Klassen

- `DatabaseQueriesEndpoint` - der Custom Endpoint (`@Endpoint(id = "database-queries")`)
- `RepositoryMonitoringAspect` - AOP Aspect, misst jede Repository-Methode
- `DatabaseQueryTracker` - sammelt die Statistiken
- `NoteRepository` / `NoteController` - Mini-Beispiel, das Queries erzeugt

## Weiter mit Modul 6

```bash
cd ../complete-monitoring-stack
```

Achtung: Modul 6 läuft auf Port 8090.
