package de.javafleet.actuator.custom;

import org.springframework.stereotype.Component;

import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * Sammelt Statistiken über Repository-Aufrufe (thread-safe).
 * Key ist "Repository.methode", z.B. "NoteRepository.findAll".
 */
@Component
public class DatabaseQueryTracker {

    public record QueryStats(String query, long count, long errors, double avgDuration, long maxDuration) {}

    private record Totals(long count, long errors, long totalMs, long maxMs) {}

    private final Map<String, Totals> totals = new ConcurrentHashMap<>();

    public void recordQuery(String repository, String method, long durationMs, boolean success) {
        totals.merge(repository + "." + method,
            new Totals(1, success ? 0 : 1, durationMs, durationMs),
            (a, b) -> new Totals(a.count + b.count, a.errors + b.errors,
                a.totalMs + b.totalMs, Math.max(a.maxMs, b.maxMs)));
    }

    /** Alle Queries, die langsamsten (Durchschnitt) zuerst. */
    public List<QueryStats> getQueryStatistics() {
        return totals.entrySet().stream()
            .map(e -> new QueryStats(e.getKey(), e.getValue().count, e.getValue().errors,
                (double) e.getValue().totalMs / e.getValue().count, e.getValue().maxMs))
            .sorted(Comparator.comparingDouble(QueryStats::avgDuration).reversed())
            .toList();
    }

    public void reset() {
        totals.clear();
    }
}
