import os
from pathlib import Path

import pandas as pd
from sqlalchemy import URL, Text, create_engine, text


DATA_DIR = Path(__file__).resolve().parents[1] / "data" / "olist"

CSV_TO_TABLE = {
    "olist_orders_dataset.csv": "orders",
    "olist_order_items_dataset.csv": "order_items",
    "olist_order_payments_dataset.csv": "order_payments",
    "olist_order_reviews_dataset.csv": "order_reviews",
    "olist_customers_dataset.csv": "customers",
    "olist_products_dataset.csv": "products",
    "olist_sellers_dataset.csv": "sellers",
    "olist_geolocation_dataset.csv": "geolocation",
    "product_category_name_translation.csv": "category_translation",
}

database_url = URL.create(
    "postgresql+psycopg",
    username="ecommerce",
    password=os.environ["POSTGRES_PASSWORD"],
    host="127.0.0.1",
    port=5432,
    database="ecommerce",
)
engine = create_engine(database_url)

results = []

with engine.begin() as connection:
    connection.execute(text("CREATE SCHEMA IF NOT EXISTS raw"))

    for filename, table in CSV_TO_TABLE.items():
        print(f"Loading {filename}...", flush=True)
        rows = pd.read_csv(DATA_DIR / filename, dtype=str, keep_default_na=False)

        rows.to_sql(
            table,
            connection,
            schema="raw",
            if_exists="replace",
            index=False,
            dtype=Text(),
            chunksize=5_000,
        )

        loaded_rows = connection.execute(
            text(f"SELECT COUNT(*) FROM raw.{table}")
        ).scalar_one()

        if loaded_rows != len(rows):
            raise RuntimeError(
                f"raw.{table}: expected {len(rows):,} rows, got {loaded_rows:,}"
            )

        results.append((table, loaded_rows))

for table, row_count in results:
    print(f"raw.{table}: {row_count:,} rows")

print(f"Loaded and verified {len(results)} tables.")