--liquibase formatted sql

--changeset sqb:008-create-rrn-operation-protocol
CREATE TABLE rrn_operations_protocol (
                                        id                   uuid         PRIMARY KEY,
                                        rrn_operation_id     uuid         NOT NULL REFERENCES rrn_operations (id),
                                        rrn                  varchar(12)  NOT NULL,
                                        action               varchar(20)  NOT NULL,
                                        old_state            varchar(20),
                                        new_state            varchar(20)  NOT NULL,
                                        cashier              varchar(100),
                                        reason               varchar(500),
                                        created_by           varchar(100),
                                        created_at           timestamptz  NOT NULL,
                                        last_modified_by     varchar(100),
                                        last_modified_at     timestamptz,
                                        is_deleted           boolean      NOT NULL DEFAULT false
);

CREATE INDEX ix_rrn_operation_protocol_rrn_operation_id ON rrn_operations_protocol (rrn_operation_id);
CREATE INDEX ix_rrn_operation_protocol_rrn ON rrn_operations_protocol (rrn);
CREATE INDEX ix_rrn_operation_protocol_created_at ON rrn_operations_protocol (created_at);
--rollback DROP TABLE rrn_operations_protocol;
