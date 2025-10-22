package de.javafleet.actuator.endpoint;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class CustomEndpointApplication {
    public static void main(String[] args) {
        SpringApplication.run(CustomEndpointApplication.class, args);
        System.out.println("\n🚀 custom-actuator-endpoint gestartet!\n");
    }
}
