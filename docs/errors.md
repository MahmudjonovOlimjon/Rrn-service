# Error codes of rrn-service

Texts live in mlt-service under module `RRN` (`crm.core.module-code`); this table is what to create there.
`{0}` is the first parameter of the `BusinessException`. Rules: `errors` skill.

| Code | Status | Param | uz | ru | en |
|---|---|---|---|---|---|
| `TERMINAL_TYPE_NOT_FOUND` | 404 | id | Terminal turi topilmadi: {0} | Тип терминала не найден: {0} | Terminal type not found: {0} |
| `TERMINAL_TYPE_CODE_TAKEN` | 409 | code | Bu kodli terminal turi bor: {0} | Тип терминала с таким кодом уже есть: {0} | A terminal type with this code exists: {0} |
| `TERMINAL_TYPE_ALREADY_ACTIVE` | 409 | code | Terminal turi allaqachon faol: {0} | Тип терминала уже активен: {0} | Terminal type is already active: {0} |
| `TERMINAL_TYPE_ALREADY_INACTIVE` | 409 | code | Terminal turi allaqachon nofaol: {0} | Тип терминала уже неактивен: {0} | Terminal type is already inactive: {0} |
