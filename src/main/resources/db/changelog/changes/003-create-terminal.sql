--liquibase formatted sql

--changeset sqb:003-create-terminal
--RRN sozlamalari
CREATE TABLE terminals (
                          id                   uuid         PRIMARY KEY,
                          terminal_no          varchar(8)   NOT NULL,
                          ref_terminal_type_id uuid         NOT NULL REFERENCES ref_terminals_type (id),
                          bxm                  varchar(5)   NOT NULL,
                          local_code           varchar(10)  NOT NULL,
                          cash_code            varchar(20)  NOT NULL,
                          account              varchar(20)  NOT NULL,
                          state                varchar(20)  NOT NULL,
                          created_by           varchar(100),
                          created_at           timestamptz  NOT NULL,
                          last_modified_by     varchar(100),
                          last_modified_at     timestamptz,
                          is_deleted           boolean      NOT NULL DEFAULT false
);

CREATE UNIQUE INDEX ux_terminal_terminal_no ON terminals (terminal_no) WHERE is_deleted = false;
CREATE INDEX ix_terminal_ref_terminal_type_id ON terminals (ref_terminal_type_id);
CREATE INDEX ix_terminal_bxm ON terminals (bxm);
CREATE INDEX ix_terminal_local_code ON terminals (local_code);
CREATE INDEX ix_terminal_cash_code ON terminals (cash_code);
CREATE INDEX ix_terminal_account ON terminals (account);
CREATE INDEX ix_terminal_state ON terminals (state);
--rollback DROP TABLE terminals;
