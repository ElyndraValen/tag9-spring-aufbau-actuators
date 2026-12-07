package de.javafleet.actuator.custom;

import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.aop.framework.AopProxyUtils;
import org.springframework.stereotype.Component;

/**
 * Misst jede Repository-Methode und meldet sie an den DatabaseQueryTracker.
 */
@Aspect
@Component
public class RepositoryMonitoringAspect {

    private static final Logger log = LoggerFactory.getLogger(RepositoryMonitoringAspect.class);

    private final DatabaseQueryTracker queryTracker;

    public RepositoryMonitoringAspect(DatabaseQueryTracker queryTracker) {
        this.queryTracker = queryTracker;
    }

    // Alle Spring-Data-Repositories (Interfaces, die von Repository erben)
    @Around("execution(* org.springframework.data.repository.Repository+.*(..))")
    public Object monitorRepositoryMethod(ProceedingJoinPoint joinPoint) throws Throwable {
        // Das Target ist immer SimpleJpaRepository - der Name des eigenen Interfaces steckt im Proxy
        String repository = AopProxyUtils.proxiedUserInterfaces(joinPoint.getThis())[0].getSimpleName();
        String method = joinPoint.getSignature().getName();
        long startTime = System.currentTimeMillis();
        boolean success = true;
        try {
            return joinPoint.proceed();
        } catch (Throwable e) {
            success = false;
            throw e;
        } finally {
            long duration = System.currentTimeMillis() - startTime;
            queryTracker.recordQuery(repository, method, duration, success);
            if (duration > 1000) {
                log.warn("Slow query detected: {}.{} took {}ms", repository, method, duration);
            }
        }
    }
}
