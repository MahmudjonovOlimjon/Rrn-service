--liquibase formatted sql

--changeset sqb:006-create-module-history
CREATE TABLE modules_hist (
                                id                   uuid         PRIMARY KEY,
                                module_id            uuid         NOT NULL REFERENCES modules (id),
                                old_state            varchar(20),
                                new_state            varchar(20)  NOT NULL,
                                old_reason           varchar(200),
                                new_reason           varchar(200),
                                old_inactive_until   date,
                                new_inactive_until   date,
                                created_by           varchar(100),
                                created_at           timestamptz  NOT NULL,
                                last_modified_by     varchar(100),
                                last_modified_at     timestamptz,
                                is_deleted           boolean      NOT NULL DEFAULT false
);

CREATE INDEX ix_module_history_module_id_created_at ON modules_hist (module_id, created_at);
--rollback DROP TABLE modules_hist;
