# Durable progress for range reconciliation workers processing one day at a time.
# Summary and daily checkpoint items share the range executionId partition.
module "gpd_reconciliation_range_runs_container" {
  source = "./.terraform/modules/__v4__/cosmosdb_sql_container"

  name                = "gpd-reconciliation-range-runs"
  resource_group_name = azurerm_resource_group.gps_rg.name
  account_name        = module.gps_cosmosdb_account.name
  database_name       = module.gpd_cosmosdb_database.name
  partition_key_paths = ["/executionId"]
  default_ttl         = -1

  autoscale_settings = contains(var.cosmos_gps_db_params.capabilities, "EnableServerless") ? null : {
    max_throughput = var.gpd_reconciliation_range_runs_throughput
  }

  indexing_policy = {
    indexing_mode = "consistent"

    included_paths = [
      "/executionId/?",
      "/documentType/?",
      "/environment/?",
      "/status/?",
      "/from/?",
      "/to/?",
      "/serviceTypesKey/?",
      "/day/?",
      "/createdAt/?",
      "/updatedAt/?",
      "/heartbeatAt/?"
    ]

    excluded_paths = [
      "/*",
      "/\"_etag\"/?"
    ]

    composite_indexes = [
      [
        { path = "/documentType", order = "ascending" },
        { path = "/status", order = "ascending" },
        { path = "/updatedAt", order = "descending" }
      ],
      [
        { path = "/documentType", order = "ascending" },
        { path = "/createdAt", order = "descending" }
      ],
      [
        { path = "/documentType", order = "ascending" },
        { path = "/day", order = "ascending" }
      ]
    ]
  }
}

variable "gpd_reconciliation_range_runs_throughput" {
  type        = number
  description = "Maximum autoscale RU/s for durable GPD reconciliation range execution progress"
  default     = 1000

  validation {
    condition = (
      var.gpd_reconciliation_range_runs_throughput >= 1000 &&
      var.gpd_reconciliation_range_runs_throughput % 1000 == 0
    )
    error_message = "Autoscale maximum throughput must be at least 1000 RU/s and a multiple of 1000."
  }
}
