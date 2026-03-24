# 📊 dbt + PostgreSQL Data Warehouse Project

## 🚀 Overview

This project demonstrates the end-to-end development of a modern data warehouse using **dbt** and **PostgreSQL**.

The goal is to transform raw transactional data into a clean, well-structured dimensional model that supports analytical use cases such as customer behavior analysis and revenue tracking.

---

## 🏗️ Architecture

The project follows a layered data modeling approach:

```
raw → staging → marts
```

* **Raw**: Source data ingested from CSV files into PostgreSQL
* **Staging**: Data cleaning, renaming, and standardization
* **Marts**: Business-level transformations and analytics-ready tables

---

## 📦 Data Models

### 🔹 Staging Layer

* `stg_customers`
* `stg_orders`
* `stg_payments`

**Purpose:**

* Standardize column names
* Ensure consistent data types
* Prepare data for downstream transformations

---

### 🔸 Marts Layer

#### `dim_customers`

A dimension table with one row per customer.

**Contains:**

* Customer information
* Number of orders
* First and most recent order dates

---

#### `fct_orders`

A fact table with one row per order.

**Contains:**

* Order details
* Customer reference
* Order status
* Total order amount (aggregated from payments)

---

## 🛠️ Technologies Used

* **dbt (Data Build Tool)** – Data transformation & modeling
* **PostgreSQL** – Data warehouse
* **Git** – Version control

---

## ⚙️ Key Concepts Applied

* Dimensional modeling (fact & dimension tables)
* Data aggregation (e.g., total payments per order)
* Use of `ref()` for dependency management in dbt
* Separation of concerns (staging vs marts)
* SQL-based transformations

---

## ▶️ How to Run the Project

1. Clone the repository:

```
git clone <your-repo-url>
```

2. Navigate to the project folder:

```
cd jaffle-dbt-project
```

3. Run dbt models:

```
dbt run
```

---

## 📈 Example Use Cases

This data model enables analysis such as:

* Customer purchase behavior
* Total revenue per order
* Order frequency per customer
* Customer lifecycle insights

---

## 📌 Future Improvements

* Add revenue metrics (e.g., LTV)
* Implement data tests in dbt
* Integrate BI tools (e.g., Power BI)
* Add orchestration (e.g., scheduling pipelines)

---

## 👤 Author

Developed by João Vitor Couto as part of a data engineering learning project.
