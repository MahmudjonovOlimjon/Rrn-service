# NNN. <What changes, in a few words>

- Status: todo | in progress | review | done | dropped
- Branch: `feature/<kebab-title>`
- MR: —
- ADR: — (`docs/adr/NNNN-...` if a costly decision is made)

## Goal
What the user or caller can do after this, and why it is needed. Two to four sentences.

## Scope
- In: endpoints, events, tables, config this task adds or changes.
- Out: what is deliberately not done here (and where it goes instead).

## Design
Layer by layer, only what applies (see the `starters` skill):

| Layer | Change |
|---|---|
| controller | |
| dto | |
| service | |
| client | |
| repository / entity / changeset | |
| event / messaging | |
| job | |
| config / Vault / helm | |

Errors: new `ErrorCode`s with status. Security: who may call, session check, sensitive data.

## Plan
- [ ] 1. ...
- [ ] 2. ...
- [ ] tests: success, business error, invalid input, security
- [ ] docs: `docs/api.md`, `docs/events.md`, `docs/errors.md`, `docs/runbook.md`, `helm/vault-keys.md` as touched
- [ ] `mvn verify` green, MR opened

## Done when
Checks a reviewer can verify: behaviour, tests, docs, Vault keys created on every environment, mlt texts created.

## Notes
What was learned while working: surprises, open questions, follow-ups (each follow-up becomes its own task).
