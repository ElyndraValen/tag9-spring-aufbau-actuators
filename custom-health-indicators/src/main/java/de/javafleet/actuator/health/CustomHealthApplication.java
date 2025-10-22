package de.javafleet.actuator.indicators;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class CustomHealthApplication {
    public static void main(String[] args) {
        SpringApplication.run(CustomHealthApplication.class, args);
        System.out.println("\n🚀 custom-health-indicators gestartet!\n");
    }
}
