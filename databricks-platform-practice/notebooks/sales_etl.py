# Databricks notebook source
# MAGIC %md
# MAGIC # Daily Sales ETL
# MAGIC Reads silver orders, cleans them, and writes the gold daily sales table.

# COMMAND ----------

from pyspark.sql import functions as F

SOURCE_TABLE = "sales_catalog.silver.orders"
TARGET_TABLE = "sales_catalog.gold.daily_sales"

# COMMAND ----------

orders = spark.table(SOURCE_TABLE)

clean_orders = (
    orders
    .dropDuplicates(["order_id"])
    .filter(F.col("order_amount") > 0)
    .filter(F.col("order_status") == "COMPLETED")
)

# COMMAND ----------

daily_sales = (
    clean_orders
    .groupBy("order_date", "region")
    .agg(
        F.count("order_id").alias("total_orders"),
        F.sum("order_amount").alias("total_revenue"),
    )
)

# COMMAND ----------

(
    daily_sales.write
    .format("delta")
    .mode("overwrite")
    .saveAsTable(TARGET_TABLE)
)

print(f"Rows written to for sample  {TARGET_TABLE}: {daily_sales.count()}")
