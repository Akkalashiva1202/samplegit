resource "databricks_cluster" "sales_job" {
  cluster_name            = "sales-etl-cluster"
  spark_version           = "13.3.x-scala2.12"
  node_type_id            = "Standard_DS4_v2"
  autotermination_minutes = 45

  autoscale {
    min_workers = 2


    max_workers = 6
  }

  spark_conf = {
    "spark.sql.shuffle.partitions" = "200"
  }

  custom_tags = {
    team = "data-engineering"
    env  = "prod"
  }
}
