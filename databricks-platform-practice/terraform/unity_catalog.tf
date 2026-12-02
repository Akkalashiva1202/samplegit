resource "databricks_catalog" "sales" {
  name    = "sales_catalog"
  comment = "Catalog for sales analytics data"
}

resource "databricks_schema" "gold" {
  catalog_name = databricks_catalog.sales.name
  name         = "gold"
  comment      = "Business-ready sales tables"
}

resource "databricks_grants" "gold_schema" {
  schema = "${databricks_catalog.sales.name}.${databricks_schema.gold.name}"

  grant {
    principal  = "analytics-team"
    privileges = ["USE_SCHEMA", "SELECT"]
  }
}
