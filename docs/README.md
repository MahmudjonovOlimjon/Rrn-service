# Docs

What this service offers and how to run it, for callers, reviewers and on-call. Keep each file current with the code (`docs-tasks` skill).

| File | For | Update when |
|---|---|---|
| [api.md](api.md) | callers: every endpoint, who may call it, its errors | an endpoint, request, response or error code changes |
| [events.md](events.md) | other services: events published and consumed, queues | an event, payload or queue changes |
| [errors.md](errors.md) | mlt-service admins: error codes and their texts in uz, ru, en | an `ErrorCode` is added or its meaning changes |
| [runbook.md](runbook.md) | on-call: dependencies, jobs, alerts, what to do when it breaks | a dependency, job, Vault path or metric changes |
| [adr/](adr/) | reviewers and future you: why a design was chosen | a decision that is costly to reverse is made |

Not here: setup and layout (`README.md`), starter usage (`STARTERS.md` of service-template), Vault keys (`helm/vault-keys.md`), work in
progress (`tasks/`).

Rules: a doc changes in the same merge request as the code it describes. Write what is true now, not history (that is
git and the ADRs). Short tables over prose. No secrets, hosts of prod or personal data in examples.
