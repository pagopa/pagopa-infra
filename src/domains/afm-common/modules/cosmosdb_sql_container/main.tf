resource "azurerm_cosmosdb_sql_container" "this" {
  name                   = var.name
  resource_group_name    = var.resource_group_name
  account_name           = var.account_name
  database_name          = var.database_name
  partition_key_paths    = [var.partition_key_path]
  throughput             = var.throughput
  default_ttl            = coalesce(var.default_ttl, 0)
  analytical_storage_ttl = var.analytical_storage_ttl
  partition_key_version  = coalesce(var.partition_key_version, 2)

  dynamic "unique_key" {
    for_each = var.unique_key_paths

    content {
      paths = [unique_key.value]
    }
  }

  dynamic "autoscale_settings" {
    for_each = var.autoscale_settings != null ? [var.autoscale_settings] : []

    content {
      max_throughput = autoscale_settings.value.max_throughput
    }
  }

  lifecycle {
    # AzureRM v4 normalizes legacy partition-key versions differently; changing them recreates containers.
    ignore_changes = [partition_key_version]
  }
}
