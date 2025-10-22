package de.javafleet.actuator.metrics.service;

import io.micrometer.core.instrument.Counter;
import io.micrometer.core.instrument.MeterRegistry;
import org.springframework.stereotype.Service;

@Service
public class OrderService {
    private final Counter orderCounter;
    
    public OrderService(MeterRegistry registry) {
        this.orderCounter = Counter.builder("orders.created")
            .description("Anzahl erstellter Bestellungen")
            .register(registry);
    }
    
    public void createOrder() {
        orderCounter.increment();
    }
}
