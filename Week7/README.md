# Week 7 – Spark Fundamentals

## Overview
This week focused on learning the fundamentals of Apache Spark and PySpark using Databricks Free Edition. The objective was to understand distributed data processing, Spark architecture, DataFrame operations, partitioning, shuffle operations, and execution plans.

## Topics Covered

### 1. Apache Spark and PySpark
- Introduction to Apache Spark.
- PySpark and its role in distributed data processing.
- SparkSession and DataFrames.

### 2. Spark Architecture
- Driver and Executors.
- Responsibilities of the Driver and Executors.
- Execution of distributed tasks.

### 3. Transformations and Actions
- Understanding lazy evaluation.
- Transformations: `select()`, `filter()`, `withColumn()`, `groupBy()`, and `orderBy()`.
- Actions: `show()`, `count()`, `collect()`, and `first()`.

### 4. Partitions
- Understanding data partitions.
- Partition-based parallel processing.
- Inspecting partition IDs using `spark_partition_id()`.
- Using `repartition()` and `coalesce()`.

### 5. Shuffle Operations
- Understanding data redistribution between partitions.
- Identifying operations that may trigger shuffle.
- Understanding the performance impact of shuffle.

### 6. Execution Plans
- Inspecting execution plans using `explain()`.
- Understanding the Catalyst optimizer.
- Identifying the `Exchange` operator in physical execution plans.

## Practical Implementation

A sample e-commerce orders dataset was created using PySpark DataFrames.

The practical exercises included:

- Creating and displaying a DataFrame.
- Inspecting the DataFrame schema and record count.
- Selecting and filtering records.
- Creating a calculated column for total order amount.
- Performing city-wise sales aggregation.
- Sorting records and removing duplicates.
- Exploring partitions and repartitioning.
- Inspecting execution plans.
- Developing a mini data processing pipeline.

## Technologies Used
- Python
- Apache Spark
- PySpark
- Databricks Free Edition

## Folder Structure

```text
Week7/
│
├── README.md
│
├── Week7_Spark_Fundamentals.ipynb
│
└── Week7_Learning_Report.pdf
```

## Learning Outcomes

- Understood the fundamentals of Apache Spark and PySpark.
- Learned how Spark distributes processing using partitions.
- Understood Driver and Executor responsibilities.
- Practised DataFrame transformations and actions.
- Explored lazy evaluation and shuffle operations.
- Learned to inspect Spark execution plans.

## Conclusion

Week 7 provided practical exposure to Spark fundamentals and distributed data processing. The exercises helped build a foundation for developing data processing and ETL pipelines using PySpark.