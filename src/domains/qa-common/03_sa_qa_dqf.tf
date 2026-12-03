module "qa_sa_dqf" {
  source            = "./.terraform/modules/__v4__/IDH/storage_account"
  env               = var.env
  idh_resource_tier = "sftp"
  product_name      = local.prefix

  domain              = local.domain
  name                = replace("${local.project}-dqf-sa", "-", "")
  resource_group_name = azurerm_resource_group.qa_rg.name
  location            = azurerm_resource_group.qa_rg.location
  embedded_subnet = {
    enabled      = true,
    vnet_name    = data.azurerm_virtual_network.spoke_data_vnet.name,
    vnet_rg_name = data.azurerm_virtual_network.spoke_data_vnet.resource_group_name,
  }

  private_dns_zone_blob_ids = [data.azurerm_private_dns_zone.privatelink_blob_azure_com.id]
  private_dns_zone_file_ids = [data.azurerm_private_dns_zone.privatelink_file_core_windows_net.id]

  network_rules = {
    default_action = "Deny"
    bypass         = ["None"]
    ip_rules = [
      "18.159.227.69",
      "3.126.198.129",
      "18.192.147.151",
      "63.184.191.90",
      "63.184.95.69",
      "63.189.21.104",
    ]
    virtual_network_subnet_ids = []
  }

  tags = module.tag_config.tags
}

# Blob container for DQF data
resource "azurerm_storage_container" "dqf_data" {
  name                  = "dqf-data"
  storage_account_id    = module.qa_sa_dqf.id
  container_access_type = "private"
}

# Blob container for pagopa by the numbers
resource "azurerm_storage_container" "pagopa_by_the_numbers" {
  name                  = "pagopa-by-the-numbers"
  storage_account_id    = module.qa_sa_dqf.id
  container_access_type = "private"
}

# Read/write SAS on dqf-data, expiry pinned far in the future (Azure requires an expiry, no "never" option)
data "azurerm_storage_account_blob_container_sas" "dqf_data" {
  connection_string = module.qa_sa_dqf.primary_connection_string
  container_name    = azurerm_storage_container.dqf_data.name

  start  = "2026-09-25T00:00:00Z"
  expiry = "2027-10-01T23:59:59Z"

  permissions {
    read   = true
    add    = true
    create = true
    write  = true
    delete = false
    list   = true
  }
}

# Read/write SAS on pagopa-by-the-numbers, expiry pinned far in the future (Azure requires an expiry, no "never" option)
data "azurerm_storage_account_blob_container_sas" "pagopa_by_the_numbers" {
  connection_string = module.qa_sa_dqf.primary_connection_string
  container_name    = azurerm_storage_container.pagopa_by_the_numbers.name

  start  = "2026-09-25T00:00:00Z"
  expiry = "2027-10-01T23:59:59Z"

  permissions {
    read   = true
    add    = true
    create = true
    write  = true
    delete = false
    list   = true
  }
}

resource "azurerm_key_vault_secret" "dqf_data_sas_token" {
  name         = "dqf-data-sas-token"
  value        = data.azurerm_storage_account_blob_container_sas.dqf_data.sas
  key_vault_id = data.azurerm_key_vault.domain_kv.id
}

resource "azurerm_key_vault_secret" "pagopa_by_the_numbers_sas_token" {
  name         = "pagopa-by-the-numbers-sas-token"
  value        = data.azurerm_storage_account_blob_container_sas.pagopa_by_the_numbers.sas
  key_vault_id = data.azurerm_key_vault.domain_kv.id
}