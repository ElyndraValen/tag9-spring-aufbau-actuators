package de.javafleet.actuator.custom;

import de.javafleet.actuator.custom.DatabaseQueryTracker.QueryStats;
import org.springframework.boot.actuate.endpoint.annotation.DeleteOperation;
import org.springframework.boot.actuate.endpoint.annotation.Endpoint;
import org.springframework.boot.actuate.endpoint.annotation.ReadOperation;
import org.springframework.boot.actuate.endpoint.annotation.Selector;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.Map;

/**
 * Custom Actuator Endpoint: /actuator/database-queries
 * (muss in management.endpoints.web.exposure.include freigeschaltet sein)
 */
@Component
@Endpoint(id = "database-queries")
public class DatabaseQueriesEndpoint {

    public record DatabaseQueriesInfo(long totalQueries, long totalErrors, int uniqueQueries, List<QueryStats> queries) {}

    private final DatabaseQueryTracker queryTracker;

    public DatabaseQueriesEndpoint(DatabaseQueryTracker queryTracker) {
        this.queryTracker = queryTracker;
    }

    // GET /actuator/database-queries
    @ReadOperation
    public DatabaseQueriesInfo getDatabaseQueries() {
        List<QueryStats> stats = queryTracker.getQueryStatistics();
        return new DatabaseQueriesInfo(
            stats.stream().mapToLong(QueryStats::count).sum(),
            stats.stream().mapToLong(QueryStats::errors).sum(),
            stats.size(),
            stats);
    }

    // GET /actuator/database-queries/{repository}
    @ReadOperation
    public List<QueryStats> getQueryDetails(@Selector String repository) {
        return queryTracker.getQueryStatistics().stream()
            .filter(s -> s.query().startsWith(repository + "."))
            .toList();
    }

    // DELETE /actuator/database-queries
    @DeleteOperation
    public Map<String, String> resetStatistics() {
        queryTracker.reset();
        return Map.of("status", "Statistics reset successfully");
    }
}
