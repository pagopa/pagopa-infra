# globalParameters/default always exists in a Data Factory, so it is imported before being managed
import {
  to = azapi_resource.data_factory_global_parameters
  id = "${data.azurerm_data_factory.obeserv_data_factory.id}/globalParameters/default"
}

resource "azapi_resource" "data_factory_global_parameters" {
  type      = "Microsoft.DataFactory/factories/globalParameters@2018-06-01"
  name      = "default"
  parent_id = data.azurerm_data_factory.obeserv_data_factory.id

  body = {
    properties = {
      evhBaseUrl = {
        type  = "String"
        value = "https://pagopa-${var.env_short}-weu-core-evh-ns04.servicebus.windows.net"
      }
    }
  }
}
