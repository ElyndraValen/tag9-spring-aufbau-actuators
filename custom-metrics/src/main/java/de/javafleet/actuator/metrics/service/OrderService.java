package de.javafleet.actuator.metrics.service;

import io.micrometer.core.instrument.Counter;
import io.micrometer.core.instrument.MeterRegistry;
import io.micrometer.core.instrument.Timer;
import org.springframework.stereotype.Service;

@Service
public class OrderService {
    private final Counter orderCounter;
    private final Timer orderTimer;
    
    public OrderService(MeterRegistry registry) {
        this.orderCounter = Counter.builder("orders.created")
            .description("Anzahl erstellter Bestellungen")
            .tag("service", "order-service")
            .register(registry);
        this.orderTimer = Timer.builder("orders.creation.duration")
            .description("Dauer einer Bestellung")
            .tag("service", "order-service")
            .register(registry);
    }
    
    public void createOrder() {
        orderTimer.record(() -> orderCounter.increment());
    }
}
