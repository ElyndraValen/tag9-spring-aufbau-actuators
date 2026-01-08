package de.javafleet.admin.server;

import de.codecentric.boot.admin.server.config.EnableAdminServer;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * Spring Boot Admin Server
 *
 * Diese Anwendung startet einen Admin Server, der alle registrierten
 * Spring Boot Anwendungen überwacht und deren Actuator-Daten visualisiert.
 *
 * Features:
 * - Health Status Übersicht
 * - Metriken-Graphen
 * - Log-Level Management
 * - Environment-Variablen
 * - Thread Dumps
 * - HTTP Traces
 *
 * Starten mit: mvn spring-boot:run
 * Öffnen unter: http://localhost:8888
 */
@SpringBootApplication
@EnableAdminServer
public class AdminServerApplication {

    public static void main(String[] args) {
        SpringApplication.run(AdminServerApplication.class, args);
    }
}
