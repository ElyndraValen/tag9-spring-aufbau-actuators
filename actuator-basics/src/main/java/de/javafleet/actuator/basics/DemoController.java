package de.javafleet.actuator.basics;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.Map;

/**
 * Demo REST Controller um die App zu testen.
 * 
 * Dieser Controller zeigt, dass die App funktioniert und gibt
 * Informationen über den aktuellen Zustand zurück.
 */
@RestController
@RequestMapping("/api")
public class DemoController {

    private int requestCount = 0;
    private final LocalDateTime startTime = LocalDateTime.now();

    /**
     * Einfacher Demo-Endpoint der zeigt, dass die App läuft.
     * 
     * @return Map mit App-Informationen
     */
    @GetMapping("/demo")
    public Map<String, Object> demo() {
        requestCount++;
        
        Map<String, Object> response = new HashMap<>();
        response.put("message", "Actuator Basics Demo läuft!");
        response.put("timestamp", LocalDateTime.now());
        response.put("startTime", startTime);
        response.put("requestCount", requestCount);
        response.put("hint", "Schaue dir die Actuator Endpoints an: /actuator");
        
        return response;
    }

    /**
     * Endpoint um die Anzahl der Requests abzufragen.
     * 
     * @return Request Count
     */
    @GetMapping("/stats")
    public Map<String, Object> stats() {
        Map<String, Object> stats = new HashMap<>();
        stats.put("requestCount", requestCount);
        stats.put("uptime", "Seit " + startTime);
        return stats;
    }
}
