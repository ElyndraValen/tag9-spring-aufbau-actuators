package de.javafleet.actuator.integration;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class PrometheusIntegrationApplication {
    public static void main(String[] args) {
        SpringApplication.run(PrometheusIntegrationApplication.class, args);
        System.out.println("\n🚀 prometheus-integration gestartet!\n");
    }
}
