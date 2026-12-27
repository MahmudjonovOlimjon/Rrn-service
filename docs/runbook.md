# Runbook of rrn-service

For on-call. Deploy and pipeline: `ci-cd` skill; pod requirements: `helm` skill; Vault keys: `helm/vault-keys.md`.

| | dev | test (QA) | staging (pre-prod) | prod |
|---|---|---|---|---|
| Namespace | `crm-ms-dev` (team minikube) | `crm-ms-test` | `crm-ms-staging` | `crm-ms` |
| Deployed from | `dev` branch, automatic | `test` branch, automatic | `staging` branch, automatic | `vX.Y.Z` tag on `master`, manual |
| Replicas | 1 | 2 | 2 | 2 (no HPA in the base-chart) |

## Depends on

| Dependency | If it is down |
|---|---|
| PostgreSQL (own database `rrn_service_<env>`) | readiness DOWN, pods out of the Service; every endpoint fails |
| valkey-cache | caches skipped (methods run against the database), slower; readiness DOWN |
| RabbitMQ | readiness DOWN; events of changes committed meanwhile are not delivered (no outbox) |
| auth-service | JWT keys cached; service token login fails when the cached token expires: calls to other services fail |
| external-service / provider | calls to outside providers fail |

## Jobs

None yet.

## Watch

| Signal | Meaning |
|---|---|
| `crm_messaging_dead_lettered_total` > 0 | a consumed event failed for good: read the DLQ message and the log by `traceId` |
| `crm_messaging_publish_total{result!="ack"}` | events not delivered to RabbitMQ |
| `resilience4j_circuitbreaker_state` open | a called service is failing |
| pod restarts, `OOMKilled` | raise `resources.limits.memory` in `helm/values-<env>.yaml` |

## Common actions

```bash
kubectl -n <ns> rollout restart deployment/rrn-service          # restart, no lost requests
kubectl -n <ns> annotate externalsecret rrn-service force-sync=$(date +%s) --overwrite   # Vault change now
kubectl -n <ns> logs deploy/rrn-service | grep <traceId>        # one request
helm -n <ns> rollback rrn-service                               # previous release
```
