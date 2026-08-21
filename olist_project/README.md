# 🛒 Olist E-Commerce Analytics Engineering Project

An end-to-end analytics engineering pipeline transforming 100,000+ Brazilian e-commerce orders into clean data models and an executive BI dashboard.

---

## Tech Stack
* **Database:** PostgreSQL (local warehouse)
* **Transformations:** dbt Core (Staging → Intermediate → Marts)
* **Ingestion:** Python (Pandas + SQLAlchemy)
* **BI Dashboard:** Metabase (Docker)
* **Version Control:** Git & GitHub

---

## Data Modeling Flow (dbt)

* **1. Staging (`models/staging/`):** Cleans column names and casts timestamps for orders, customers, items, and payments.
* **2. Intermediate (`models/intermediate/`):** Joins staged orders with customer locations (`int_orders_joined_with_customers`).
* **3. Marts (`models/marts/`):** Aggregates revenue and payments to the `order_id` grain to create the final clean sales table (`mart_orders`).

---

## Data Quality Tests
Automated data tests configured in `mart_orders.yml`:
* **`unique`:** Ensures no duplicate `order_id` records.
* **`not_null`:** Guarantees `order_id` and `customer_id` are never blank.

---

## 📊 Executive Dashboard & Key Findings
* **Total Revenue:** 13.6M BRL across 99,441 orders.
* **Top Market:** São Paulo (`SP`) accounts for over 5.2M BRL (~38% of total revenue).
* **Fulfillment:** 97.02% of all orders successfully reached `delivered` status.

---

## How to Run Locally

```bash
# 1. Load raw CSVs to Postgres
python3 load_data.py

# 2. Run dbt models and tests
cd olist_project
dbt run
dbt test