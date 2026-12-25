--liquibase formatted sql

--changeset sqb:013-create-rrn-operation-history
CREATE TABLE rrn_operations_hist (
                                       id                   uuid         PRIMARY KEY,
                                       rrn_operation_id     uuid         NOT NULL REFERENCES rrn_operations (id),
                                       rrn                  varchar(12)  NOT NULL,
                                       operated_at          timestamptz  NOT NULL,
                                       bxm                  varchar(5)   NOT NULL,
                                       local_code           varchar(10)  NOT NULL,
                                       cash_code            varchar(20)  NOT NULL,
                                       module_id            uuid,
                                       ref_terminal_type_id uuid         NOT NULL,
                                       terminal_no          varchar(8),
                                       amount               numeric(19,2) NOT NULL,
                                       state                varchar(20)  NOT NULL,
                                       by_exception         boolean      NOT NULL,
                                       cashier              varchar(100) NOT NULL,
                                       created_by           varchar(100),
                                       created_at           timestamptz  NOT NULL,
                                       last_modified_by     varchar(100),
                                       last_modified_at     timestamptz,
                                       is_deleted           boolean      NOT NULL DEFAULT false
);

CREATE INDEX ix_rrn_operation_history_rrn_operation_id_created_at ON rrn_operations_hist (rrn_operation_id, created_at);
--rollback DROP TABLE rrn_operations_hist;
