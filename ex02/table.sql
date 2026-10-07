-- Exercise 02: the first table, built by hand from one CSV file.
--
-- The table is named after the file without its extension, and the
-- column names match the CSV header exactly.
--
-- Six different data types are used, as the subject asks:
--   TIMESTAMP, VARCHAR, INTEGER, NUMERIC, BIGINT, UUID
-- The DATETIME column comes first, which the subject makes mandatory.
--
-- Create the table, then load the file:
--   psql -U myousaf -d piscineds -h localhost -W -f ex02/table.sql
--   psql -U myousaf -d piscineds -h localhost -W -c \
--     "\copy data_2022_oct FROM 'customer/data_2022_oct.csv' WITH (FORMAT csv, HEADER true)"

DROP TABLE IF EXISTS data_2022_oct;

CREATE TABLE data_2022_oct (
    event_time   TIMESTAMP      NOT NULL,
    event_type   VARCHAR(32)    NOT NULL,
    product_id   INTEGER        NOT NULL,
    price        NUMERIC(10, 2) NOT NULL,
    user_id      BIGINT         NOT NULL,
    -- A few rows carry no session. COPY in CSV format reads an empty
    -- field as NULL, so this column stays nullable.
    user_session UUID
);
