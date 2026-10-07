#!/bin/sh
# Exercise 03: create one table per CSV file of the customer folder.
#
# Each table is named after its file, without the extension, and keeps
# the schema of exercise 02: a DATETIME column first, then six
# different data types in all.
#
# Usage:
#   PGPASSWORD=mysecretpassword ./ex03/automatic_table.sh [customer_dir]
#
# The folder defaults to "customer". Connection settings come from the
# usual libpq variables, with the values of the subject as defaults.

set -eu

CUSTOMER_DIR="${1:-customer}"
PGHOST="${PGHOST:-localhost}"
PGUSER="${PGUSER:-myousaf}"
PGDATABASE="${PGDATABASE:-piscineds}"
export PGHOST PGUSER PGDATABASE

# Run psql with the settings above and stop on the first error.
run_psql() {
    psql -v ON_ERROR_STOP=1 -q "$@"
}

if [ ! -d "$CUSTOMER_DIR" ]; then
    echo "error: no folder named '$CUSTOMER_DIR'" >&2
    exit 1
fi

found=0
for csv in "$CUSTOMER_DIR"/*.csv; do
    [ -f "$csv" ] || continue
    found=1
    table=$(basename "$csv" .csv)

    # Only a plain identifier becomes a table name. A file with any
    # other name is skipped instead of being pasted into SQL.
    case "$table" in
        *[!a-z0-9_]* | [!a-z_]*)
            echo "skip: '$table' is not a valid table name" >&2
            continue
            ;;
    esac

    echo "creating table $table from $csv"
    run_psql <<SQL
DROP TABLE IF EXISTS $table;
CREATE TABLE $table (
    event_time   TIMESTAMP      NOT NULL,
    event_type   VARCHAR(32)    NOT NULL,
    product_id   INTEGER        NOT NULL,
    price        NUMERIC(10, 2) NOT NULL,
    user_id      BIGINT         NOT NULL,
    user_session UUID
);
SQL
    run_psql -c "\copy $table FROM '$csv' WITH (FORMAT csv, HEADER true)"
done

if [ "$found" -eq 0 ]; then
    echo "error: no CSV file in '$CUSTOMER_DIR'" >&2
    exit 1
fi

echo "done"
