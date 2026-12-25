--liquibase formatted sql

--changeset sqb:011-create-terminal-history
CREATE TABLE terminals_hist (
                                  id                   uuid         PRIMARY KEY,
                                  terminal_id          uuid         NOT NULL REFERENCES terminals (id),
                                  terminal_no          varchar(8)   NOT NULL,
                                  ref_terminal_type_id uuid         NOT NULL,
                                  bxm                  varchar(5)   NOT NULL,
                                  local_code           varchar(10)  NOT NULL,
                                  cash_code            varchar(20)  NOT NULL,
                                  account              varchar(20)  NOT NULL,
                                  state                varchar(20)  NOT NULL,
                                  module_codes         varchar(500),
                                  created_by           varchar(100),
                                  created_at           timestamptz  NOT NULL,
                                  last_modified_by     varchar(100),
                                  last_modified_at     timestamptz,
                                  is_deleted           boolean      NOT NULL DEFAULT false
);

CREATE INDEX ix_terminal_history_terminal_id_created_at ON terminals_hist (terminal_id, created_at);
--rollback DROP TABLE terminals_hist;
