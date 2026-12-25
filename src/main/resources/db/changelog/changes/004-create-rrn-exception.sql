--liquibase formatted sql

--changeset sqb:004-create-rrn-exception
--Istisnolar
CREATE TABLE rrn_exceptions (
                               id                   uuid         PRIMARY KEY,
                               criterion            varchar(20)  NOT NULL,
                               value                varchar(20)  NOT NULL,
                               bxm                  varchar(5),
                               local_code           varchar(10),
                               cash_code            varchar(20),
                               amount_limit         numeric(19,2),
                               starts_at            timestamptz  NOT NULL,
                               ends_at              timestamptz,
                               reason               varchar(500) NOT NULL,
                               cancelled            boolean      NOT NULL DEFAULT false,
                               created_by           varchar(100),
                               created_at           timestamptz  NOT NULL,
                               last_modified_by     varchar(100),
                               last_modified_at     timestamptz,
                               is_deleted           boolean      NOT NULL DEFAULT false
);

CREATE INDEX ix_rrn_exception_criterion_value ON rrn_exceptions (criterion, value);
CREATE INDEX ix_rrn_exception_starts_at ON rrn_exceptions (starts_at);
CREATE INDEX ix_rrn_exception_ends_at ON rrn_exceptions (ends_at);
--rollback DROP TABLE rrn_exceptions;
