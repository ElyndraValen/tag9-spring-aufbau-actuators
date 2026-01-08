package de.javafleet.admin.client;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * Spring Boot Admin Client Demo
 *
 * Diese Anwendung registriert sich automatisch beim Admin Server
 * und stellt alle Actuator-Endpoints zur Verfügung.
 *
 * Voraussetzung: Der Admin Server muss zuerst gestartet werden!
 *
 * Starten mit: mvn spring-boot:run
 * API unter: http://localhost:8080
 * Admin UI: http://localhost:8888
 */
@SpringBootApplication
public class AdminClientApplication {

    public static void main(String[] args) {
        SpringApplication.run(AdminClientApplication.class, args);
    }
}
