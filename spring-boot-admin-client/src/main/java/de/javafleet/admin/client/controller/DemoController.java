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
@RequestMapping("/api")
public class DemoController {

    private static final Logger log = LoggerFactory.getLogger(DemoController.class);
    private final AtomicInteger requestCounter = new AtomicInteger(0);

    /**
     * Einfacher Hello Endpoint
     */
    @GetMapping("/hello")
    public Map<String, Object> hello(@RequestParam(defaultValue = "World") String name) {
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
    @GetMapping("/logs")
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
    @GetMapping("/load")
    public Map<String, Object> simulateLoad(@RequestParam(defaultValue = "100") int iterations) {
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
    @GetMapping("/status")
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
