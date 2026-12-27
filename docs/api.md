# API of rrn-service

Base paths: `/api/v1/rrn` (user JWT, through api-gateway) and `/internal/v1/rrn` (service JWT, crm-ms services
only). Every answer is the common envelope `{ success, data, meta, error, traceId, timestamp }`; `error.code` is listed
per endpoint, the texts are in [errors.md](errors.md). Swagger UI: `/swagger-ui.html` (not on prod).

Every endpoint can also answer 400 `COMMON_VALIDATION_FAILED` (invalid body), 401 (no or bad token) and 500.

## Terminal types `/api/v1/rrn/terminal-types`

| Method | Path | Access | Body -> data | Errors |
|---|---|---|---|---|
| GET | `/{id}` | user | -> `RefTerminalTypeResponse` | 404 `TERMINAL_TYPE_NOT_FOUND` |
| GET | `?page=0&size=20` | user | -> `RefTerminalTypeResponse[]`, `meta` = page (size <= 100) | — |
| POST | `/` | user | `RefTerminalTypeCreateRequest` -> `RefTerminalTypeResponse` | 409 `TERMINAL_TYPE_CODE_TAKEN` |
| POST | `/{id}/activate` | user | -> `RefTerminalTypeResponse` | 404 `TERMINAL_TYPE_NOT_FOUND`, 409 `TERMINAL_TYPE_ALREADY_ACTIVE` |
| POST | `/{id}/deactivate` | user | -> `RefTerminalTypeResponse` | 404 `TERMINAL_TYPE_NOT_FOUND`, 409 `TERMINAL_TYPE_ALREADY_INACTIVE` |

`RefTerminalTypeCreateRequest`: `code` (required, <= 20).
`RefTerminalTypeResponse`: `id`, `code`, `state` (`ACTIVE`, `INACTIVE`).
