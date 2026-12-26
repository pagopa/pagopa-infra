

data "azurerm_resource_group" "identity_rg" {
  name = "${local.product}-identity-rg"
}

data "azurerm_key_vault" "key_vault" {
  name                = "${local.project_short}-kv"
  resource_group_name = "${local.product}-${var.location_short}-${local.domain}-sec-rg"

}

data "azurerm_key_vault_secret" "dqf_data_sas_token" {
  name         = "dqf-data-sas-token"
  key_vault_id = data.azurerm_key_vault.key_vault.id
}

data "azurerm_key_vault_secret" "core_sftp_dqf_data_sas_token" {
  name         = "core-sftp-dqf-data-sas-token"
  key_vault_id = data.azurerm_key_vault.key_vault.id
}

data "azurerm_key_vault_secret" "qa_hub_google_client_id" {
  name         = "google-client-id"
  key_vault_id = data.azurerm_key_vault.key_vault.id
}

data "azurerm_key_vault_secret" "qa_hub_google_client_secret" {
  name         = "google-client-secret"
  key_vault_id = data.azurerm_key_vault.key_vault.id
}

data "azurerm_key_vault_secret" "qa_hub_nextauth_secret" {
  name         = "nextauth-secret"
  key_vault_id = data.azurerm_key_vault.key_vault.id
}

data "azurerm_resource_group" "monitor_rg" {
  name = local.monitor_rg_name
}

data "azurerm_log_analytics_workspace" "log_analytics_workspace" {
  name                = local.log_analytics_workspace_name
  resource_group_name = local.log_analytics_workspace_resource_group_name
}

data "azurerm_application_insights" "application_insights" {
  name                = local.application_insight_name
  resource_group_name = data.azurerm_resource_group.monitor_rg.name
}

#
# Actions Group
#

data "azurerm_monitor_action_group" "slack" {
  resource_group_name = local.monitor_resource_group_name
  name                = local.monitor_action_group_slack_name
}

data "azurerm_monitor_action_group" "email" {
  resource_group_name = local.monitor_resource_group_name
  name                = local.monitor_action_group_email_name
}

data "azurerm_virtual_network" "hub_vnet" {
  name                = local.hub_vnet_name
  resource_group_name = local.hub_vnet_resource_group_name
}

data "azurerm_virtual_network" "spoke_data_vnet" {
  name                = local.spoke_data_vnet_name
  resource_group_name = local.spoke_data_vnet_resource_group_name
}

data "azurerm_virtual_network" "spoke_compute_vnet" {
  name                = local.spoke_compute_vnet_name
  resource_group_name = local.spoke_compute_vnet_resource_group_name
}

data "azurerm_virtual_network" "spoke_security_vnet" {
  name                = local.spoke_security_vnet_name
  resource_group_name = local.spoke_security_vnet_resource_group_name
}

data "azurerm_virtual_network" "spoke_streaming_vnet" {
  name                = local.spoke_streaming_vnet_name
  resource_group_name = local.spoke_streaming_vnet_resource_group_name
}

data "azurerm_virtual_network" "spoke_tools_vnet" {
  name                = local.spoke_tools_vnet_name
  resource_group_name = local.spoke_tools_vnet_resource_group_name
}


data "azurerm_private_dns_zone" "internal" {
  name                = local.internal_dns_zone_name
  resource_group_name = local.internal_dns_zone_resource_group_name
}



data "azurerm_kubernetes_cluster" "aks" {
  name                = local.aks_name
  resource_group_name = local.aks_rg_name
}

data "azurerm_api_management" "apim" {
  name                = local.apim_name
  resource_group_name = local.apim_rg_name
}

data "azurerm_private_dns_zone" "azurewebsites" {
  name                = "privatelink.azurewebsites.net"
  resource_group_name = local.private_dns_zone_rg_name
}

# Database
data "azurerm_postgresql_flexible_server" "qa_postgresql" {
  name                = "${local.project}-flexible-postgresql"
  resource_group_name = "${local.project}-db-rg"
}

data "azurerm_key_vault_secret" "pgres_flex_admin_login" {
  name         = "db-administrator-login"
  key_vault_id = data.azurerm_key_vault.key_vault.id
}

data "azurerm_key_vault_secret" "pgres_flex_admin_pwd" {
  name         = "db-administrator-login-password"
  key_vault_id = data.azurerm_key_vault.key_vault.id
}

# Redis
data "azurerm_managed_redis" "qa_redis" {
  name                = "${local.project}-redis"
  resource_group_name = "${local.project}-redis-rg"
}