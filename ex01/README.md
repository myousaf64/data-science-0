# Exercise 01: show me your DB

The subject asks for a tool, not for a file. This folder holds the
compose file that starts the tool, so a fresh clone needs no install.

## Start it

```sh
docker compose -f ex00/docker-compose.yml up -d
docker compose -f ex01/docker-compose.yml up -d
```

Then open <http://localhost:8080>. Server mode is off, so pgAdmin
opens straight away. If it ever asks, the login is
`admin@example.com` with the password `mysecretpassword`.

## Connect to the database

| Field | Value |
|---|---|
| Host | `postgres` |
| Port | `5432` |
| Database | `piscineds` |
| User | `myousaf` |
| Password | `mysecretpassword` |

pgAdmin shares the `piscineds` network with the database, so it uses
the service name `postgres` as the host, not `localhost`.

## Search by record ID

The subject asks for a tool that finds a record by its ID easily.

1. Open **Servers > piscineds > Databases > piscineds > Schemas >
   public > Tables**.
2. Right-click a table, then **View/Edit Data > Filtered Rows**.
3. Type a filter, for example `product_id = 5712790`, and run it.

The query tool does the same thing from SQL:

```sql
SELECT * FROM items WHERE product_id = 5712790;
SELECT * FROM data_2022_oct WHERE user_id = 555934765 ORDER BY event_time;
```
