--liquibase formatted sql

--changeset sqb:007-create-terminal-module
CREATE TABLE terminals_module (
                                 id                   uuid         PRIMARY KEY,
                                 terminal_id          uuid         NOT NULL REFERENCES terminals (id),
                                 module_id            uuid         NOT NULL REFERENCES modules (id),
                                 created_by           varchar(100),
                                 created_at           timestamptz  NOT NULL,
                                 last_modified_by     varchar(100),
                                 last_modified_at     timestamptz,
                                 is_deleted           boolean      NOT NULL DEFAULT false
);

CREATE UNIQUE INDEX ux_terminal_module_terminal_id_module_id ON terminals_module (terminal_id, module_id) WHERE is_deleted = false;
CREATE INDEX ix_terminal_module_module_id ON terminals_module (module_id);
--rollback DROP TABLE terminals_module;
