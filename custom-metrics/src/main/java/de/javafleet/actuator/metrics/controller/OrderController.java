package de.javafleet.actuator.metrics.controller;

import de.javafleet.actuator.metrics.service.OrderService;
import org.springframework.web.bind.annotation.*;
import java.util.Map;

@RestController
@RequestMapping("/api/orders")
public class OrderController {
    private final OrderService orderService;
    
    public OrderController(OrderService orderService) {
        this.orderService = orderService;
    }
    
    @PostMapping
    public Map<String, String> createOrder() {
        orderService.createOrder();
        return Map.of("status", "created");
    }
}
