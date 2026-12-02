terraform {
  required_providers {
    databricks = {
      source = "databricks/databricks"
    }
  }
}

variable "databricks_host" {
  description = "Workspace URL, e.g. https://adb-1234567890123456.7.azuredatabricks.net"
  type        = string
}

# Authentication token is read from the DATABRICKS_TOKEN environment variable.
provider "databricks" {
  host = var.databricks_host
}
