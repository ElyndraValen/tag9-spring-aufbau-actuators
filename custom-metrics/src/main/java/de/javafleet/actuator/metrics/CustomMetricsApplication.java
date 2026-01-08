package de.javafleet.actuator.metrics;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class CustomMetricsApplication {
    public static void main(String[] args) {
        SpringApplication.run(CustomMetricsApplication.class, args);
        System.out.println("\n🚀 custom-metrics gestartet!\n");
    }
}
