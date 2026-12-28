# secret previously managed by qi-common (azurerm_key_vault_secret.azure_data_explorer_re_application_key)
data "azurerm_key_vault_secret" "azure_data_explorer_re_application_key" {
  name         = "azure-data-explorer-re-application-key"
  key_vault_id = data.azurerm_key_vault.qi_kv.id
}

import {
  to = azurerm_key_vault_secret.secret["azure-data-explorer-re-application-key"]
  id = data.azurerm_key_vault_secret.azure_data_explorer_re_application_key.id
}
