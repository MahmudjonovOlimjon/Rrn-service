# rrn-service

crm-ms service RRN. Built from [service-template](http://latif.local:8929/crm/backend/docs/service-template):
Spring Boot 4.1 / Java 25, parent `common-parent`, `common-*` starters (usage: `STARTERS.md` and the `Example*` classes
of service-template, rules: the `crm-skills` plugin).

| | |
|---|---|
| Package | `uz.sqb.crm.rrn` |
| Application name / client id | `rrn-service` |
| mlt module | `RRN` |
| API / internal paths | `/api/v1/rrn`, `/internal/v1/rrn` |
| Database | `rrn_service_<env>` (own database and user per environment); local default `rrn` |
| Vault | `crm-ms-<env>/rrn-service`, client secret `crm-ms-<env>/clients/rrn-service` (keys: `helm/vault-keys.md`) |

## Build and run

```bash
mvn verify
mvn spring-boot:run -Dspring-boot.run.profiles=dev   # needs Postgres on localhost:5432 (database rrn)
```

Reading `common-*` packages needs a `gitlab-maven` server in `~/.m2/settings.xml` (deploy token with
`read_package_registry`, see `common/REGISTRY.md`). `common-parent` fails `mvn verify` below 30% line coverage.

## Profiles

| File | Profile |
|---|---|
| `application.yml` | all: local defaults (Postgres and Redis on localhost), JWT on, no mlt |
| `application-dev.yml` | `dev`: JWT off, stack traces and bodies in responses/logs |
| `application-test.yml` | `test`: QA (`crm-ms-test`), as staging |
| `application-staging.yml` | `staging`: env-driven, Swagger open |
| `application-prod.yml` | `prod`: env-driven, Swagger off, request log masked |
| `src/test/resources/application-junit.yml` | `junit`: H2, Liquibase and JWT off |

Staging and prod have no defaults: a missing variable fails the start.

## Layout

| Path | Purpose |
|---|---|
| `.gitlab-ci.yml`, `.dockerignore` | the same in every service, never edited here |
| `Dockerfile` | runs `target/*.jar` as non-root |
| `docs/` | `api.md`, `events.md`, `errors.md`, `runbook.md`, `adr/` |
| `tasks/` | one file per piece of work (`000-template.md`) |
| `helm/` | values for the DevOps base-chart, Vault keys in `vault-keys.md` |
| `src/main/resources/db/changelog/` | Liquibase changesets, from `001` |
