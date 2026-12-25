--liquibase formatted sql

--changeset sqb:002-create-ref-terminal-type
--Terminallar ro'yxati
CREATE TABLE ref_terminals_type (
                                   id                   uuid         PRIMARY KEY,
                                   code                 varchar(20)  NOT NULL,
                                   state                varchar(20)  NOT NULL,
                                   created_by           varchar(100),
                                   created_at           timestamptz  NOT NULL,
                                   last_modified_by     varchar(100),
                                   last_modified_at     timestamptz,
                                   is_deleted           boolean      NOT NULL DEFAULT false
);

CREATE UNIQUE INDEX ux_ref_terminal_type_code ON ref_terminals_type (code) WHERE is_deleted = false;
--rollback DROP TABLE ref_terminals_type;
