# SQL Server Data Warehouse & Analytics Project

Welcome to my **SQL Server Data Warehouse** repository! This project demonstrates an end-to-end data warehousing and business intelligence solution—from raw data ingestion to analytics-ready star-schema modeling and SQL reporting.

---

## 🏗️ Data Architecture

This project implements a **Medallion Architecture** (**Bronze**, **Silver**, and **Gold** layers) using Microsoft SQL Server:

* **Bronze Layer:** Ingests raw data as-is from source CSV files (ERP and CRM systems) into SQL Server tables.
* **Silver Layer:** Performs data cleansing, standardization, deduplication, and normalization to prepare reliable datasets.
* **Gold Layer:** Models business-ready data into a **Star Schema** (Fact and Dimension tables) optimized for analytical queries and BI reporting.

---

## 📋 Project Requirements

### Building the Data Warehouse (Data Engineering)

#### Objective
Develop a modern data warehouse using SQL Server to consolidate enterprise sales data, enabling accurate analytical reporting and data-driven decision-making.

#### Specifications
* **Data Sources:** Import raw datasets from two source systems (**ERP** and **CRM**) provided as CSV files.
* **Data Quality:** Identify, cleanse, and resolve missing values, formatting inconsistencies, and duplicates prior to downstream modeling.
* **Integration:** Combine both source systems into a unified, query-friendly relational data model designed for analytical workloads.
* **Scope:** Focus on the latest current-state dataset; historical slowly changing dimension tracking is out of scope for this version.
* **Documentation:** Maintain clear schema documentation and data dictionaries to support business stakeholders and analytics teams.

---

### BI: Analytics & Reporting (Data Analytics)

#### Objective
Develop SQL-based analytical queries to deliver actionable insights into:
* **Customer Behavior:** Segmentation, purchasing patterns, and demographic distribution.
* **Product Performance:** Revenue contribution, category trends, and top-performing SKUs.
* **Sales Trends:** Time-series performance, order volume growth, and regional sales metrics.

These insights empower stakeholders with key business metrics to guide strategic decision-making.

---

## 🛠️ Tech Stack & Tools
* **Database Engine:** Microsoft SQL Server (`SQLEXPRESS`)
* **Query Language:** T-SQL (Stored Procedures, Views, Window Functions, CTEs)
* **Development Environment:** SQL Server Management Studio (SSMS)
* **Version Control:** Git & GitHub

---

## 📂 Repository Structure

```text
sql-data-warehouse-project/
│
├── datasets/               # Raw ERP and CRM source CSV files
├── docs/                   # Data architecture diagrams, data catalog, and naming conventions
├── scripts/
│   ├── bronze/             # DDL and bulk load scripts for raw ingestion
│   ├── silver/             # Data cleansing and transformation stored procedures
│   └── gold/               # Views and star-schema dimension/fact models
├── tests/                  # Data quality checks and validation queries
└── README.md               # Project overview and documentation

