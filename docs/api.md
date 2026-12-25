# API of rrn-service

Base paths: `/api/v1/rrn` (user JWT, through api-gateway) and `/internal/v1/rrn` (service JWT, crm-ms services
only). Every answer is the common envelope `{ success, data, meta, error, traceId, timestamp }`; `error.code` is listed
per endpoint, the texts are in [errors.md](errors.md). Swagger UI: `/swagger-ui.html` (not on prod).

Every endpoint can also answer 400 `COMMON_VALIDATION_FAILED` (invalid body), 401 (no or bad token) and 500.

No endpoints yet.
