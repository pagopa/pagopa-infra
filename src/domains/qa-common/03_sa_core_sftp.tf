# Storage account managed by the infra team, for now it exists only in dev
data "azurerm_storage_account" "core_sftp" {
  count = var.core_sftp_sa_enabled ? 1 : 0

  name                = replace("${local.product}-${var.location_short}-core-sftp-sa", "-", "")
  resource_group_name = "${local.product}-${var.location_short}-core-sftp-rg"
}

# Blob container for DQF data
resource "azurerm_storage_container" "core_sftp_dqf_data" {
  count = var.core_sftp_sa_enabled ? 1 : 0

  name                  = "dqf-data"
  storage_account_id    = data.azurerm_storage_account.core_sftp[0].id
  container_access_type = "private"
}

# Blob container for pagopa by the numbers
resource "azurerm_storage_container" "core_sftp_pagopa_by_the_numbers" {
  count = var.core_sftp_sa_enabled ? 1 : 0

  name                  = "pagopa-by-the-numbers"
  storage_account_id    = data.azurerm_storage_account.core_sftp[0].id
  container_access_type = "private"
}

# Read/write SAS on dqf-data, expiry pinned far in the future (Azure requires an expiry, no "never" option)
data "azurerm_storage_account_blob_container_sas" "core_sftp_dqf_data" {
  count = var.core_sftp_sa_enabled ? 1 : 0

  connection_string = data.azurerm_storage_account.core_sftp[0].primary_connection_string
  container_name    = azurerm_storage_container.core_sftp_dqf_data[0].name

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
data "azurerm_storage_account_blob_container_sas" "core_sftp_pagopa_by_the_numbers" {
  count = var.core_sftp_sa_enabled ? 1 : 0

  connection_string = data.azurerm_storage_account.core_sftp[0].primary_connection_string
  container_name    = azurerm_storage_container.core_sftp_pagopa_by_the_numbers[0].name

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

resource "azurerm_key_vault_secret" "core_sftp_dqf_data_sas_token" {
  count = var.core_sftp_sa_enabled ? 1 : 0

  name         = "core-sftp-dqf-data-sas-token"
  value        = data.azurerm_storage_account_blob_container_sas.core_sftp_dqf_data[0].sas
  key_vault_id = data.azurerm_key_vault.domain_kv.id
}

resource "azurerm_key_vault_secret" "core_sftp_pagopa_by_the_numbers_sas_token" {
  count = var.core_sftp_sa_enabled ? 1 : 0

  name         = "core-sftp-pagopa-by-the-numbers-sas-token"
  value        = data.azurerm_storage_account_blob_container_sas.core_sftp_pagopa_by_the_numbers[0].sas
  key_vault_id = data.azurerm_key_vault.domain_kv.id
}
