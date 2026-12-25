--liquibase formatted sql

--changeset sqb:009-create-terminal-protocol
CREATE TABLE terminals_protocol (
                                   id                   uuid         PRIMARY KEY,
                                   terminal_id          uuid         NOT NULL REFERENCES terminals (id),
                                   action               varchar(20)  NOT NULL,
                                   field_name           varchar(50),
                                   old_value            varchar(500),
                                   new_value            varchar(500),
                                   reason               varchar(500),
                                   created_by           varchar(100),
                                   created_at           timestamptz  NOT NULL,
                                   last_modified_by     varchar(100),
                                   last_modified_at     timestamptz,
                                   is_deleted           boolean      NOT NULL DEFAULT false
);

CREATE INDEX ix_terminal_protocol_terminal_id_created_at ON terminals_protocol (terminal_id, created_at);
--rollback DROP TABLE terminals_protocol;
