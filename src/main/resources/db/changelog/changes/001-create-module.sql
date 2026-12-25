--liquibase formatted sql

--changeset sqb:001-create-module
--Ishtirokchi modullar
CREATE TABLE modules (
                        id                   uuid         PRIMARY KEY,
                        code                 varchar(20)  NOT NULL,
                        short_name_ru        varchar(100) NOT NULL,
                        short_name_uzc       varchar(100) NOT NULL,
                        short_name_uz        varchar(100) NOT NULL,
                        short_name_en        varchar(100) NOT NULL,
                        full_name_ru         varchar(200) NOT NULL,
                        full_name_uzc        varchar(200) NOT NULL,
                        full_name_uz         varchar(200) NOT NULL,
                        full_name_en         varchar(200) NOT NULL,
                        state                varchar(20)  NOT NULL,
                        reason               varchar(200),
                        inactive_until       date,
                        created_by           varchar(100),
                        created_at           timestamptz  NOT NULL,
                        last_modified_by     varchar(100),
                        last_modified_at     timestamptz,
                        is_deleted           boolean      NOT NULL DEFAULT false
);

CREATE UNIQUE INDEX ux_module_code ON modules (code) WHERE is_deleted = false;
CREATE INDEX ix_module_state ON modules (state);
--rollback DROP TABLE modules;
