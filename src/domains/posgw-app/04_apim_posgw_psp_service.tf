##############
## Products ##
##############

module "apim_posgw_psp_service_product" {
  source = "./.terraform/modules/__v4__/api_management_product"

  product_id   = "posgw-psp-service"
  display_name = "posgw pagoPA PSP service"
  description  = "Product for posgw pagoPA PSP service"

  api_management_name = local.apim_name
  resource_group_name = local.apim_rg_name

  published             = true
  subscription_required = true
  approval_required     = true
  subscriptions_limit   = 1000

  policy_xml = file("./api_product/_base_policy.xml")
}

###########################
## API posgw PSP service ##
###########################
locals {
  apim_posgw_psp_service_api = {
    display_name          = "pagoPA posgw - PSP service API"
    description           = "API exposed to POS gateway components to interact with the PSP POS layer"
    path                  = "posgw/psp-service"
    subscription_required = true
    service_url           = null
  }
}

resource "azurerm_api_management_api_version_set" "posgw_psp_service_api" {
  name                = "${local.project}-psp-service-api"
  resource_group_name = local.apim_rg_name
  api_management_name = local.apim_name
  display_name        = local.apim_posgw_psp_service_api.display_name
  versioning_scheme   = "Segment"
}

# backend pagopa-posgw-psp-service not deployed yet: the API is exposed ahead of the service
module "apim_posgw_psp_service_api_v1" {
  source = "./.terraform/modules/__v4__/api_management_api"

  name                  = "${local.project}-psp-service-api"
  api_management_name   = local.apim_name
  resource_group_name   = local.apim_rg_name
  product_ids           = [module.apim_posgw_psp_service_product.product_id]
  subscription_required = local.apim_posgw_psp_service_api.subscription_required
  version_set_id        = azurerm_api_management_api_version_set.posgw_psp_service_api.id
  api_version           = "v1"

  description  = local.apim_posgw_psp_service_api.description
  display_name = local.apim_posgw_psp_service_api.display_name
  path         = local.apim_posgw_psp_service_api.path
  protocols    = ["https"]
  service_url  = local.apim_posgw_psp_service_api.service_url

  content_format = "openapi"
  content_value = templatefile("./api/posgw-psp-service/v1/_openapi.json.tpl", {
    hostname = local.apim_hostname
  })

  xml_content = templatefile("./api/posgw-psp-service/v1/_base_policy.xml.tpl", {
    hostname = local.domain_hostname
  })

  # both ci and psp specs share the service-level tag pagopa-pos-gateway-layer, this avoids a race condition
  depends_on = [module.apim_posgw_ci_service_api_v1]
}

# DEV only mock with hardcoded responses (triggers in api/posgw-psp-service/v1/README.md): TODO remove it once psp-service is deployed on DEV
resource "azurerm_api_management_api_operation_policy" "posgw_psp_service_get_pos_terminal_list_mock" {
  count               = var.env_short == "d" ? 1 : 0
  api_name            = module.apim_posgw_psp_service_api_v1.name
  api_management_name = local.apim_name
  resource_group_name = local.apim_rg_name
  operation_id        = "getPosTerminalList"

  xml_content = file("./api/posgw-psp-service/v1/get_pos_terminal_list_mock.xml.tpl")
}

# subscription key for posgw components (ci-service) calling the PSP service API
resource "azurerm_api_management_subscription" "posgw_psp_service_subkey" {
  api_management_name = data.azurerm_api_management.apim.name
  resource_group_name = data.azurerm_api_management.apim.resource_group_name
  product_id          = module.apim_posgw_psp_service_product.id
  display_name        = "Subscription for posgw PSP service API"
  allow_tracing       = false
  state               = "active"
}

resource "azurerm_key_vault_secret" "posgw_psp_service_subscription_key" {
  name         = "psp-service-apim-subscription-key"
  value        = azurerm_api_management_subscription.posgw_psp_service_subkey.primary_key
  content_type = "text/plain"
  key_vault_id = data.azurerm_key_vault.key_vault.id
}
