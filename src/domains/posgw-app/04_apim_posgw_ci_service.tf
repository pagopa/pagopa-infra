##############
## Products ##
##############

module "apim_posgw_ci_service_product" {
  source = "./.terraform/modules/__v4__/api_management_product"

  product_id   = "posgw-ci-service"
  display_name = "posgw pagoPA CI service"
  description  = "Product for posgw pagoPA CI service"

  api_management_name = local.apim_name
  resource_group_name = local.apim_rg_name

  published             = true
  subscription_required = true
  approval_required     = true
  subscriptions_limit   = 1000

  policy_xml = file("./api_product/_base_policy.xml")
}

##########################
## API posgw ci service ##
##########################
locals {
  apim_posgw_ci_service_api = {
    display_name          = "pagoPA posgw - CI service API"
    description           = "API exposed to creditor institutions to integrate with the POS gateway flow"
    path                  = "posgw/ci-service"
    subscription_required = false # TODO: temporarily open, set to true once EC subs are handled by backoffice
    service_url           = null
  }
}

resource "azurerm_api_management_api_version_set" "posgw_ci_service_api" {
  name                = "${local.project}-ci-service-api"
  resource_group_name = local.apim_rg_name
  api_management_name = local.apim_name
  display_name        = local.apim_posgw_ci_service_api.display_name
  versioning_scheme   = "Segment"
}

module "apim_posgw_ci_service_api_v1" {
  source = "./.terraform/modules/__v4__/api_management_api"

  name                  = "${local.project}-ci-service-api"
  api_management_name   = local.apim_name
  resource_group_name   = local.apim_rg_name
  product_ids           = [module.apim_posgw_ci_service_product.product_id]
  subscription_required = local.apim_posgw_ci_service_api.subscription_required
  version_set_id        = azurerm_api_management_api_version_set.posgw_ci_service_api.id
  api_version           = "v1"

  description  = local.apim_posgw_ci_service_api.description
  display_name = local.apim_posgw_ci_service_api.display_name
  path         = local.apim_posgw_ci_service_api.path
  protocols    = ["https"]
  service_url  = local.apim_posgw_ci_service_api.service_url

  content_format = "openapi"
  content_value = templatefile("./api/posgw-ci-service/v1/_openapi.json.tpl", {
    hostname = local.apim_hostname
  })

  xml_content = templatefile("./api/posgw-ci-service/v1/_base_policy.xml.tpl", {
    hostname = local.domain_hostname
  })
}
