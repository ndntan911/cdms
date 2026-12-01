-- +goose Up
CREATE TABLE IF NOT EXISTS products (
    id               INTEGER PRIMARY KEY,
    sku              TEXT NULL,
    partner_sku      TEXT NULL,
    name             TEXT NULL,

    asset_type       SMALLINT NULL,
    -- 1 = Single
    -- 2 = Bundle
    -- 3 = MultipleBarcodes

    has_serial       BOOLEAN NOT NULL DEFAULT FALSE,
    has_expiration   BOOLEAN NOT NULL DEFAULT FALSE,

    color            TEXT NULL,
    size             TEXT NULL,
    description      TEXT NULL,

    is_active        BOOLEAN NOT NULL DEFAULT TRUE,

    units            TEXT[] NULL
);

-- +goose Down
DROP TABLE IF EXISTS products;
