--liquibase formatted sql

--changeset sqb:010-create-ref-terminal-type-history
CREATE TABLE ref_terminals_type_hist (
                                           id                   uuid         PRIMARY KEY,
                                           ref_terminal_type_id uuid         NOT NULL REFERENCES ref_terminals_type (id),
                                           code                 varchar(20)  NOT NULL,
                                           state                varchar(20)  NOT NULL,
                                           created_by           varchar(100),
                                           created_at           timestamptz  NOT NULL,
                                           last_modified_by     varchar(100),
                                           last_modified_at     timestamptz,
                                           is_deleted           boolean      NOT NULL DEFAULT false
);

CREATE INDEX ix_ref_terminal_type_history_type_id_created_at ON ref_terminals_type_hist (ref_terminal_type_id, created_at);
--rollback DROP TABLE ref_terminals_type_hist;
