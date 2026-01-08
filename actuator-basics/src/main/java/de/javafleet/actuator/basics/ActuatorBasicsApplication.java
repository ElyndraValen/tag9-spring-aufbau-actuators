package de.javafleet.actuator.basics;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * Haupt-Application für Actuator Basics Demo.
 * 
 * Diese App demonstriert:
 * - Grundlegendes Actuator Setup
 * - Standard Actuator Endpoints
 * - Health Check Konfiguration
 * - Info Endpoint
 * 
 * @author Elyndra Valen
 * @version 1.0.0
 */
@SpringBootApplication
public class ActuatorBasicsApplication {

    public static void main(String[] args) {
        SpringApplication.run(ActuatorBasicsApplication.class, args);
        
        System.out.println("\n" +
            "========================================\n" +
            "🚀 Actuator Basics gestartet!\n" +
            "========================================\n" +
            "📊 Actuator Endpoints:\n" +
            "   → http://localhost:8080/actuator\n" +
            "   → http://localhost:8080/actuator/health\n" +
            "   → http://localhost:8080/actuator/info\n" +
            "   → http://localhost:8080/actuator/metrics\n" +
            "\n" +
            "🔍 Test-Endpoint:\n" +
            "   → http://localhost:8080/api/demo\n" +
            "========================================\n"
        );
    }
}
