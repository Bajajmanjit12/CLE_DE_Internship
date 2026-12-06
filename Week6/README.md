# Retail Data Modelling Project

## 1. Project Overview

This project demonstrates the design and implementation of a retail data model using Microsoft SQL Server. It covers OLTP database design, normalization, OLAP data warehousing, Star Schema modelling, ETL operations, and Slowly Changing Dimension (SCD) Type 2.

## 2. Technologies Used

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- Draw.io (diagrams.net)
- Visual Studio Code
- Git and GitHub

## 3. Project Structure

```text
Data_Modelling/
│
├── README.md
├── sql/
│   ├── 02_create_oltp_tables.sql
│   ├── 03_insert_sample_data.sql
│   ├── 04_oltp_joins.sql
│   ├── 05_normalization_demo.sql
│   ├── 06_create_star_schema.sql
│   ├── 07_load_dimensions.sql
│   ├── 08_load_fact_sales.sql
│   └── 09_scd_type2.sql
│
├── diagrams/
│   ├── OLTP_ERD.drawio
│   ├── OLTP_ERD.png
│   ├── OLAP_Star_Schema.drawio
│   └── OLAP_Star_Schema.png
│
└── screenshots/
```

## 4. OLTP Database Design

The transactional database is named `RetailDataWarehouse`.

It contains five normalized tables:

1. Customers
2. Categories
3. Products
4. Orders
5. OrderItems

Primary keys and foreign keys establish relationships between the tables.

## 5. Normalization

The project demonstrates the principles of:

- First Normal Form (1NF): Atomic values in each column.
- Second Normal Form (2NF): No partial dependency on a composite candidate key.
- Third Normal Form (3NF): No transitive dependency of non-key attributes.

## 6. OLAP Star Schema

The analytical database is named `RetailDW`.

It contains:

- `FactSales` — stores sales measures and dimension keys.
- `DimCustomer` — stores customer details and historical versions.
- `DimProduct` — stores product and category information.
- `DimDate` — stores calendar attributes.

**Fact table grain:** One row represents one product line within an order.

## 7. ETL Process

Data is extracted from the OLTP database, transformed through SQL joins and calculations, and loaded into the warehouse dimension and fact tables.

The sales amount is calculated as:

`SalesAmount = Quantity × UnitPrice`

## 8. Slowly Changing Dimension Type 2

SCD Type 2 preserves historical changes in customer information.

When a customer's city changes:

1. The previous record is marked as historical (`IsCurrent = 0`).
2. Its end date is updated.
3. A new record is inserted with a new surrogate key.
4. The new record is marked current (`IsCurrent = 1`).

This maintains customer history without overwriting the previous version.

## 9. Project Outcome

The project demonstrates how transactional data can be transformed into an analytical Star Schema for reporting and historical analysis using Microsoft SQL Server.