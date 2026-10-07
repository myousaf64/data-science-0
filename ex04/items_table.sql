-- Exercise 04: the items table.
--
-- The column names come from item.csv. Three different data types are
-- used, which is what the subject asks for:
--   INTEGER, BIGINT, VARCHAR
--
-- category_code and brand are empty on many rows, so both stay
-- nullable: COPY in CSV format reads an empty field as NULL.
--
-- Create the table, then load the file:
--   psql -U myousaf -d piscineds -h localhost -W -f ex04/items_table.sql
--   psql -U myousaf -d piscineds -h localhost -W -c \
--     "\copy items FROM 'items/item.csv' WITH (FORMAT csv, HEADER true)"

DROP TABLE IF EXISTS items;

CREATE TABLE items (
    product_id    INTEGER NOT NULL,
    -- The category identifiers run past two billion, so INTEGER is
    -- too narrow here.
    category_id   BIGINT,
    category_code VARCHAR(128),
    brand         VARCHAR(64)
);
