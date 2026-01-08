package de.javafleet.admin.client.health;

import org.springframework.boot.actuate.health.Health;
import org.springframework.boot.actuate.health.HealthIndicator;
import org.springframework.stereotype.Component;

import java.util.Random;

/**
 * Custom Health Indicator für Demo-Zwecke
 *
 * Zeigt in der Admin UI wie Custom Health Checks visualisiert werden.
 * Simuliert gelegentlich Warnungen um die UI-Darstellung zu demonstrieren.
 */
@Component
public class CustomHealthIndicator implements HealthIndicator {

    private final Random random = new Random();

    @Override
    public Health health() {
        // Simuliere gelegentlich verschiedene Health-Stati
        int chance = random.nextInt(100);

        if (chance < 5) {
            // 5% Chance für DOWN
            return Health.down()
                    .withDetail("error", "Simulierter Fehler für Demo")
                    .withDetail("errorCode", "DEMO_ERROR_001")
                    .build();
        } else if (chance < 15) {
            // 10% Chance für WARNING (als OUT_OF_SERVICE)
            return Health.status("WARNING")
                    .withDetail("warning", "Simulierte Warnung")
                    .withDetail("message", "System läuft, aber mit Einschränkungen")
                    .build();
        }

        // 85% Chance für UP
        return Health.up()
                .withDetail("service", "Custom Demo Service")
                .withDetail("version", "1.0.0")
                .withDetail("uptime", System.currentTimeMillis() / 1000 + " Sekunden seit Epoch")
                .build();
    }
}
