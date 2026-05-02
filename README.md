# order-event-platform

A learning project: event-driven microservices on Spring Boot + Kafka, focused on the patterns that matter in production.

## What this teaches

- **Transactional outbox pattern** — keeping a DB write and a Kafka publish atomic
- **Idempotent consumers** — handling at-least-once delivery without double-processing
- **Dead-letter topics + retries** — what to do when a message fails
- **Testcontainers integration tests** — testing real Kafka + Postgres, not mocks
- **Observability** — metrics that matter for an event-driven system

## Architecture

```
   POST /orders
        |
        v
  +--------------+        OrderCreated         +-------------------+
  | order-service|  ----------------------->   | inventory-service |
  |  (REST API)  |                             |                   |
  +--------------+                             +-------------------+
        |                                              |
        | OrderCreated                                 | InventoryReserved
        v                                              v
  +-------------------+                          (downstream consumers)
  | payment-service   |
  +-------------------+
```

## Step progression (commits)

1. ✅ **Skeleton** — multi-module Gradle, stub services, Docker Compose
2. order-service: REST endpoint + JPA, naive `publish then save` (deliberately broken)
3. Fix with **outbox pattern** + polling publisher
4. inventory-service: basic `@KafkaListener`
5. Make consumer **idempotent** (idempotency table)
6. Add **DLT + retry topic** with `DefaultErrorHandler`
7. payment-service: same shape, different domain
8. **Testcontainers** integration test for the full flow
9. **Observability**: Micrometer metrics

## Run it

```bash
# Start Kafka + Postgres + Kafka UI
docker compose up -d

# Build everything
./gradlew build

# Run a service
./gradlew :order-service:bootRun
```

- Kafka UI: http://localhost:8090
- order-service: http://localhost:8081
- inventory-service: http://localhost:8082
- payment-service: http://localhost:8083
- Postgres: localhost:5432 (user: `app`, pass: `app`)
