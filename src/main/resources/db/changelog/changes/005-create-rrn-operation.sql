--liquibase formatted sql

--changeset sqb:005-create-rrn-operation
--RRN reyestri
CREATE TABLE rrn_operations (
                               id                   uuid         PRIMARY KEY,
                               rrn                  varchar(12)  NOT NULL,
                               operated_at          timestamptz  NOT NULL,
                               bxm                  varchar(5)   NOT NULL,
                               local_code           varchar(10)  NOT NULL,
                               cash_code            varchar(20)  NOT NULL,
                               module_id            uuid         REFERENCES modules (id),
                               ref_terminal_type_id uuid         NOT NULL REFERENCES ref_terminals_type (id),
                               terminal_no          varchar(8),
                               amount               numeric(19,2) NOT NULL,
                               state                varchar(20)  NOT NULL,
                               by_exception         boolean      NOT NULL DEFAULT false,
                               cashier              varchar(100) NOT NULL,
                               created_by           varchar(100),
                               created_at           timestamptz  NOT NULL,
                               last_modified_by     varchar(100),
                               last_modified_at     timestamptz,
                               is_deleted           boolean      NOT NULL DEFAULT false
);

CREATE INDEX ix_rrn_operation_rrn ON rrn_operations (rrn);
CREATE INDEX ix_rrn_operation_operated_at ON rrn_operations (operated_at);
CREATE INDEX ix_rrn_operation_state ON rrn_operations (state);
CREATE INDEX ix_rrn_operation_module_id ON rrn_operations (module_id);
CREATE INDEX ix_rrn_operation_ref_terminal_type_id ON rrn_operations (ref_terminal_type_id);
CREATE INDEX ix_rrn_operation_bxm ON rrn_operations (bxm);
CREATE INDEX ix_rrn_operation_cash_code ON rrn_operations (cash_code);
CREATE INDEX ix_rrn_operation_terminal_no ON rrn_operations (terminal_no);
--rollback DROP TABLE rrn_operations;
