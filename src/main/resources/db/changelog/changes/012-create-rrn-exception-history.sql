--liquibase formatted sql

--changeset sqb:012-create-rrn-exception-history
CREATE TABLE rrn_exceptions_hist (
                                       id                   uuid         PRIMARY KEY,
                                       rrn_exception_id     uuid         NOT NULL REFERENCES rrn_exceptions (id),
                                       criterion            varchar(20)  NOT NULL,
                                       value                varchar(20)  NOT NULL,
                                       bxm                  varchar(5),
                                       local_code           varchar(10),
                                       cash_code            varchar(20),
                                       amount_limit         numeric(19,2),
                                       starts_at            timestamptz  NOT NULL,
                                       ends_at              timestamptz,
                                       reason               varchar(500) NOT NULL,
                                       cancelled            boolean      NOT NULL,
                                       created_by           varchar(100),
                                       created_at           timestamptz  NOT NULL,
                                       last_modified_by     varchar(100),
                                       last_modified_at     timestamptz,
                                       is_deleted           boolean      NOT NULL DEFAULT false
);

CREATE INDEX ix_rrn_exception_history_rrn_exception_id_created_at ON rrn_exceptions_hist (rrn_exception_id, created_at);
--rollback DROP TABLE rrn_exceptions_hist;
