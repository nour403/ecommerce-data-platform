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