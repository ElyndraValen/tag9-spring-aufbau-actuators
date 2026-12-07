package de.javafleet.actuator.complete;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class CompleteMonitoringApplication {
    public static void main(String[] args) {
        SpringApplication.run(CompleteMonitoringApplication.class, args);
        System.out.println("\n🚀 complete-monitoring-stack gestartet!\n");
    }
}
