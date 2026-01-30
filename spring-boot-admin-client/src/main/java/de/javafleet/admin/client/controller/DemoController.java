package de.javafleet.admin.client.controller;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Demo Controller für Spring Boot Admin Visualisierung
 *
 * Dieser Controller erzeugt verschiedene Log-Ausgaben und Metriken,
 * die in der Admin UI sichtbar werden.
 */
@RestController
public class DemoController {

    @GetMapping(value = "/", produces = "text/html")
    public String index() {
        return """
            <!DOCTYPE html>
            <html>
            <head>
                <title>Spring Boot Admin Client - Demo</title>
                <style>
                    body { font-family: Arial, sans-serif; margin: 40px; background: #f5f5f5; }
                    h1 { color: #333; }
                    .links { display: flex; flex-direction: column; gap: 10px; max-width: 500px; }
                    a { background: #4CAF50; color: white; padding: 15px 20px; text-decoration: none;
                        border-radius: 5px; display: block; }
                    a:hover { background: #45a049; }
                    a.admin { background: #2196F3; }
                    a.admin:hover { background: #1976D2; }
                    .section { margin-top: 30px; }
                    h2 { color: #666; font-size: 16px; }
                </style>
            </head>
            <body>
                <h1>Spring Boot Admin Client - Demo Endpoints</h1>

                <div class="section">
                    <h2>API Endpoints</h2>
                    <div class="links">
                        <a href="/api/hello" target="_blank">/api/hello - Hello Endpoint</a>
                        <a href="/api/logs" target="_blank">/api/logs - Demo Logs erzeugen</a>
                        <a href="/api/status" target="_blank">/api/status - Status Info</a>
                        <a href="/api/load" target="_blank">/api/load - Last simulieren</a>
                    </div>
                </div>

                <div class="section">
                    <h2>Actuator Endpoints</h2>
                    <div class="links">
                        <a href="/actuator" target="_blank">/actuator - Alle Actuator Endpoints</a>
                        <a href="/actuator/health" target="_blank">/actuator/health - Health Check</a>
                    </div>
                </div>

                <div class="section">
                    <h2>Admin UI</h2>
                    <div class="links">
                        <a href="http://localhost:8888" target="_blank" class="admin">Spring Boot Admin UI (Port 8888)</a>
                    </div>
                </div>
            </body>
            </html>
            """;
    }

    private static final Logger log = LoggerFactory.getLogger(DemoController.class);
    private final AtomicInteger requestCounter = new AtomicInteger(0);

    /**
     * Einfacher Hello Endpoint
     */
    @GetMapping("/api/hello")
    public Map<String, Object> hello(@RequestParam(name = "name", defaultValue = "World") String name) {
        int count = requestCounter.incrementAndGet();
        log.info("Hello endpoint aufgerufen für: {} (Request #{})", name, count);

        return Map.of(
            "message", "Hello, " + name + "!",
            "requestNumber", count,
            "timestamp", System.currentTimeMillis()
        );
    }

    /**
     * Endpoint der verschiedene Log-Level demonstriert
     * Nützlich um Log-Level Änderungen in Admin UI zu testen
     */
    @GetMapping("/api/logs")
    public Map<String, String> demonstrateLogs() {
        log.trace("TRACE: Sehr detaillierte Debug-Information");
        log.debug("DEBUG: Debug-Information für Entwickler");
        log.info("INFO: Normale Betriebsmeldung");
        log.warn("WARN: Warnung - etwas könnte problematisch sein");
        log.error("ERROR: Fehler aufgetreten (nur Demo!)");

        return Map.of(
            "status", "Logs wurden geschrieben",
            "hinweis", "Schaue in die Admin UI unter 'Loggers' um Log-Level zu ändern"
        );
    }

    /**
     * Simuliert Last für Metriken-Visualisierung
     */
    @GetMapping("/api/load")
    public Map<String, Object> simulateLoad(@RequestParam(name = "iterations", defaultValue = "100") int iterations) {
        log.info("Starte Load-Simulation mit {} Iterationen", iterations);

        long start = System.currentTimeMillis();

        // Simuliere etwas Arbeit
        double result = 0;
        for (int i = 0; i < iterations * 1000; i++) {
            result += Math.sqrt(i) * Math.sin(i);
        }

        long duration = System.currentTimeMillis() - start;
        log.info("Load-Simulation abgeschlossen in {} ms", duration);

        return Map.of(
            "iterations", iterations * 1000,
            "durationMs", duration,
            "result", result
        );
    }

    /**
     * Health Check Endpoint (zusätzlich zum Actuator)
     */
    @GetMapping("/api/status")
    public Map<String, Object> status() {
        return Map.of(
            "status", "UP",
            "application", "Spring Boot Admin Client Demo",
            "totalRequests", requestCounter.get(),
            "freeMemory", Runtime.getRuntime().freeMemory() / 1024 / 1024 + " MB",
            "totalMemory", Runtime.getRuntime().totalMemory() / 1024 / 1024 + " MB"
        );
    }
}
