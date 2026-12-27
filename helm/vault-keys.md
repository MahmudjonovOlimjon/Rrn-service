# Vault keys for rrn-service

Every setting of the pod comes from Vault, secret or not: the profile too (`SPRING_PROFILES_ACTIVE`, in `crm-ms-<env>/shared/common`).
`pod.env` in the values files holds only the OTel pod identity on dev (read from the pod, so it cannot come from
Vault). The JVM options are in the Dockerfile, the observability switch in `application-<env>.yml`. Store `vault-backend`, mount `secret`, path
`crm-ms-<env>/...` on every environment. Each key becomes an
environment variable of the pod. Values never go into Git. "Default" is the fallback in `application.yml`, used on dev only: staging and prod have no defaults.

Own path `crm-ms-<env>/<service>` (`crm-ms-<env>/rrn-service`, `externalSecret.remoteKey` in `helm/values-<env>.yaml`):

| Key | Required | Default | Note |
|---|---|---|---|
| `SPRING_PROFILES_ACTIVE` | all | — | from `crm-ms-<env>/shared/common`, the same for every service: `dev`, `test`, `staging`, `prod`. Never in the own path too (a key in two paths fails the sync); without it Spring falls back to the local defaults (`localhost`) and the pod never gets ready |
| `DB_URL` | all | `jdbc:postgresql://localhost:5432/rrn` | own database `rrn_service_<env>`; dev: `jdbc:postgresql://192.168.0.101:5432/rrn_service_dev` |
| `DB_USERNAME` | staging, prod | `rrn` | own database user, never shared: `rrn_service_<env>`, the same name as the database |
| `DB_PASSWORD` | staging, prod | `rrn` | |
| `RABBITMQ_USERNAME` | all | `guest` | own RabbitMQ user of this service (`rrn-service`), never shared; infra creates it with permissions on `^rrn-service\.` plus the `.events` exchanges it consumes |
| `RABBITMQ_PASSWORD` | all | `guest` | |
| `EXTERNAL_SERVICE_URL` | all | `http://localhost:8083` | from `crm-ms-<env>/shared/common` (the same for every service; never in the own path too); `http://external-service` |
| `JWK_SET_URI` | staging, prod | — | from `crm-ms-<env>/shared/common` (the same for every service; never in the own path too); `http://auth-service/.well-known/jwks.json` |
| `MLT_SERVICE_URL` | staging, prod | — | from `crm-ms-<env>/shared/common` (the same for every service; never in the own path too); `http://mlt-service` |

Shared paths (`externalSecret.sharedKeys`), the same for every service that lists them; each holds the whole
connection, address and login, except RabbitMQ (only the address there, the login is per service):

| Path | Keys | Required | Note |
|---|---|---|---|
| `crm-ms-<env>/shared/valkey` | `REDIS_PASSWORD`; `REDIS_SENTINEL_MASTER` / `REDIS_SENTINEL_NODES` only to override the `application.yml` defaults (`valkey-cache`, `valkey-cache-sentinel:26379`), `REDIS_SENTINEL_USERNAME` (default `sentinel`) + `REDIS_SENTINEL_PASSWORD` (only if the Sentinels need auth) | all | Sentinel on every Kubernetes env (`application.yml`, `on-cloud-platform: kubernetes`); `REDIS_HOST`/`REDIS_PORT` only for local runs |
| `crm-ms-<env>/shared/common` | `SPRING_PROFILES_ACTIVE` (`dev`, `test`, `staging`, `prod`), the service addresses: `JWK_SET_URI`, `AUTH_SERVICE_URL`, `AUTH_TOKEN_URL`, `EXTERNAL_SERVICE_URL`, `MLT_SERVICE_URL`, `SMS_SERVICE_URL`, `CAPTCHA_SERVICE_URL` | all | the profile of every service of the environment. Latif minikube only: `SPRING_MAIN_CLOUD_PLATFORM=none`, so Spring skips the Kubernetes Sentinel section and uses the plain `REDIS_HOST` of `shared/valkey`; never on the sqb clusters |
| `crm-ms-<env>/shared/valkey-state` | `STATE_REDIS_PASSWORD`; `STATE_REDIS_SENTINEL_MASTER` / `STATE_REDIS_SENTINEL_NODES` only to override the defaults (`valkey-state`, `valkey-state-sentinel:26379`), `STATE_REDIS_SENTINEL_USERNAME` (default `sentinel`) + `STATE_REDIS_SENTINEL_PASSWORD` (only if the Sentinels need auth) | all | `@RequireActiveSession` reads session keys there |
| `crm-ms-<env>/shared/rabbitmq` | `RABBITMQ_HOST`, `RABBITMQ_VHOST` | all | dev: `192.168.0.101`, vhost `/`; one vhost for all services. The login is in the own path: each service has its own user |
| `crm-ms-<env>/shared/observability` | `CRM_STARTER_OBSERVABILITY_EXPORT_ENABLED` (`true`), `MANAGEMENT_OPENTELEMETRY_TRACING_EXPORT_OTLP_ENDPOINT`, `MANAGEMENT_OTLP_METRICS_EXPORT_URL` | all | dev: the OTel agent on the minikube host (`http://192.168.0.101:4318/v1/...`); staging, prod: the agent Service `http://otel-agent.observability.svc:4318/v1/...` (the agent adds the pod identity) |

A key in both the own path and a shared path fails the sync: keep each key in one path. A shared value changes for all its services: each
gets it at its own ESO refresh and restarts, so keep the old value valid until every service has restarted.

Client secret: path `crm-ms-<env>/clients/<service>`, key `client_secret`, in `sharedKeys`: it lands in the Secret
`<service>` and only that key is mounted as `/etc/crm/client/secret`. Every environment, dev too. Rotation: the job rotates the secret in auth-service with a grace period, writes Vault, then force-syncs the
ExternalSecret `<service>` (`kubectl annotate externalsecret <service> force-sync=$(date +%s) --overwrite`); Reloader
restarts the pods. Without the force-sync ESO picks it up within 1h: keep the grace period longer than that.

Postgres and RabbitMQ are external, on 192.168.0.101 for dev; Valkey runs in the namespace behind Sentinel
(`valkey-cache`, `valkey-state`). The cluster runs no database for this service.
Every listed path must exist, and every required key in it: a missing path stops the pod from starting, a missing key
fails Spring at startup (`Could not resolve placeholder`); either way `helm --wait` fails the deploy job and the release stays failed until the next deploy.
