data "azurerm_resource_group" "db_rg" {
  name = local.db_resource_group_name
}

data "azurerm_key_vault_secret" "pgres_flex_admin_pwd" {
  name         = "db-aux-administrator-login-password"
  key_vault_id = data.azurerm_key_vault.kv.id
}

# Postgres Flexible Server subnet
module "postgres_flexible_snet" {
  source = "./.terraform/modules/__v4__/IDH/subnet"

  name                 = "${local.project}-aux-pgres-flexible-snet"
  resource_group_name  = data.azurerm_resource_group.rg_vnet.name
  virtual_network_name = data.azurerm_virtual_network.vnet.name
  service_endpoints    = ["Microsoft.Storage"]

  env               = var.env
  idh_resource_tier = "postgres_flexible"
  product_name      = var.prefix

  tags = module.tag_config.tags
}

module "nodo_aux_postgres_flexible_server" {
  source = "./.terraform/modules/__v4__/IDH/postgres_flexible_server"

  name                = "${local.project}-aux-flexible-postgresql"
  location            = data.azurerm_resource_group.db_rg.location
  resource_group_name = data.azurerm_resource_group.db_rg.name

  idh_resource_tier  = var.pgres_flex_params.idh_resource_tier
  pg_bouncer_enabled = false
  product_name       = var.prefix
  env                = var.env

  private_dns_zone_id         = data.azurerm_private_dns_zone.postgres.id
  administrator_login         = "azureuser"
  administrator_password      = data.azurerm_key_vault_secret.pgres_flex_admin_pwd.value
  diagnostic_settings_enabled = var.pgres_flex_params.pgres_flex_diagnostic_settings_enabled
  log_analytics_workspace_id  = var.env_short != "d" ? data.azurerm_log_analytics_workspace.log_analytics.id : null

  custom_metric_alerts = var.custom_metric_alerts
  alert_action = [
    {
      action_group_id    = data.azurerm_monitor_action_group.email.id
      webhook_properties = null
    },
    {
      action_group_id    = data.azurerm_monitor_action_group.slack_nodo.id
      webhook_properties = null
    }
  ]

  delegated_subnet_id      = module.postgres_flexible_snet.id
  private_dns_registration = var.pgres_flex_params.enable_private_dns_registration
  private_dns_zone_name    = "${var.env_short}.internal.postgresql.pagopa.it"
  private_dns_zone_rg_name = data.azurerm_private_dns_zone.postgres.resource_group_name
  private_dns_record_cname = "nodo-aux-db"

  tags = local.tags_grafana

  geo_replication = {
    enabled                     = var.pgres_flex_params.geo_replication_enabled
    name                        = "test-replica"
    subnet_id                   = module.postgres_flexible_snet.id
    location                    = var.location
    private_dns_registration_ve = true
  }
}

# Nodo database
resource "azurerm_postgresql_flexible_server_database" "nodo_aux_db" {
  name      = var.pgres_flex_nodo_aux_db_name
  server_id = module.nodo_aux_postgres_flexible_server.id
  collation = "en_US.utf8"
  charset   = "utf8"
}
