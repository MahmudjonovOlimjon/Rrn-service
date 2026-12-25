# Events of rrn-service

RabbitMQ through common-messaging. Exchange of this service: `rrn-service.events` (topic), routing key = event
type. Every message is an `EventEnvelope` (`eventId`, `sagaId`, `userId`, `sid`, `traceId`, time) around the payload.
Rules for changing an event: `events` skill.

## Published

| Type | Payload | Sent when |
|---|---|---|

## Consumed

| Type | From | Queue | Listener | Does |
|---|---|---|---|---|
