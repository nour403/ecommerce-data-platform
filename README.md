# E-commerce Data Platform

This project turns Olist marketplace data into a tested data warehouse
and a Power BI dashboard for retail managers.

The dashboard will answer three questions:

- Which product categories are growing?
- Where are deliveries arriving late?
- How often do customers come back?


## Raw data ingestion

A Python loader imports the nine Olist CSVs into the PostgreSQL `raw` schema.
It loads source fields as text and checks that each table's row count matches
the number of records read from its CSV. All nine tables are loaded in one
transaction.

| Raw table | Rows loaded |
| --- | ---: |
| `raw.orders` | 99,441 |
| `raw.order_items` | 112,650 |
| `raw.order_payments` | 103,886 |
| `raw.order_reviews` | 99,224 |
| `raw.customers` | 99,441 |
| `raw.products` | 32,951 |
| `raw.sellers` | 3,095 |
| `raw.geolocation` | 1,000,163 |
| `raw.category_translation` | 71 |

Source: [Olist Brazilian E-Commerce Public Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).


C:\Users\DELL\ecommerce-data-platform>docker compose up -d
[+] up 1/1
 ✔ Container ecommerce-data-platform-postgres-1 Running                 0.0s

C:\Users\DELL\ecommerce-data-platform>docker compose exec -T postgres psql -U ecommerce -d ecommerce < docs\sql\check_order_item_grain.sql
 item_rows | orders_with_items | unique_item_keys | duplicate_key_rows
-----------+-------------------+------------------+--------------------
    112650 |             98666 |           112650 |                  0
(1 row)


C:\Users\DELL\ecommerce-data-platform>docker compose exec -T postgres psql -U ecommerce -d ecommerce < docs\sql\check_payment_fanout.sql
 matched_orders | item_rows_before_join | rows_after_direct_join | actual_payment_total | payment_total_after_direct_join
----------------+-----------------------+------------------------+----------------------+---------------------------------
          98665 |                112647 |                 117601 |          15846280.17 |                     20308134.71
(1 row)


C:\Users\DELL\ecommerce-data-platform>docker compose exec -T postgres psql -U ecommerce -d ecommerce < docs\sql\check_payment_fanout.sql
 matched_orders | item_rows_before_join | rows_after_direct_join | actual_payment_total | payment_total_after_direct_join
----------------+-----------------------+------------------------+----------------------+---------------------------------
          98665 |                112647 |                 117601 |          15846280.17 |                     20308134.71
(1 row)

## Why payment totals belong at the order grain

For the 98,665 Olist orders with both items and payments, joining the two
raw tables directly on `order_id` expanded 112,647 item rows to 117,601 rows.
It inflated the payment total from R$15,846,280.17 to R$20,308,134.71
(about 28.2%).

The planned warehouse keeps item prices at one row per order line and
payment totals at one row per order. This lets the dashboard sum payments
without counting the same order total once per item.

[Reproduce the SQL check](docs/sql/check_payment_fanout.sql).





C:\Users\DELL\ecommerce-data-platform>.venv-dbt\Scripts\dbt.exe debug --project-dir dbt_project --profiles-dir dbt_project
15:19:13  Running with dbt=1.12.7
15:19:13  dbt version: 1.12.7
15:19:13  python version: 3.14.3
15:19:13  python path: C:\Users\DELL\ecommerce-data-platform\.venv-dbt\Scripts\python.exe
15:19:13  os info: Windows-11-10.0.26300-SP0
15:19:13  Using profiles dir at dbt_project
15:19:13  Using profiles.yml file at dbt_project\profiles.yml
15:19:13  Using dbt_project.yml file at dbt_project\dbt_project.yml
15:19:13  adapter type: postgres
15:19:13  adapter version: 1.11.0
15:19:14  Configuration:
15:19:14    profiles.yml file [OK found and valid]
15:19:14    dbt_project.yml file [OK found and valid]
15:19:14  Required dependencies:
15:19:14   - git [OK found]

15:19:14  Connection:
15:19:14    host: 127.0.0.1
15:19:14    port: 5432
15:19:14    user: ecommerce
15:19:14    database: ecommerce
15:19:14    schema: analytics
15:19:14    connect_timeout: 10
15:19:14    role: None
15:19:14    search_path: None
15:19:14    keepalives_idle: 0
15:19:14    sslmode: None
15:19:14    sslcert: None
15:19:14    sslkey: None
15:19:14    sslrootcert: None
15:19:14    application_name: dbt
15:19:14    autocommit: False
15:19:14    retries: 1
15:19:14  Registered adapter: postgres=1.11.0
15:19:17    Connection test: [OK connection ok]

15:19:17  All checks passed!
