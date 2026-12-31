# ndphost header
locals {
  ndphost_header_file = templatefile("./api_product/nodo_pagamenti_api/ndphost_header.xml.tpl", {
    content = file("./api_product/nodo_pagamenti_api/env/${var.env}/ndphost_header.xml")
  })

  ndptarget_header_file = file("./api_product/nodo_pagamenti_api/ndptarget_header.xml")

  paymentStatus_caller_file = file("./api_product/nodo_pagamenti_api/paymentStatus_caller.xml")
}

# NDP HOST header fragment
resource "terraform_data" "sha256_ndphost_header" {
  input = sha256(local.ndphost_header_file)
}
resource "azapi_resource" "ndphost_header" {
  type      = "Microsoft.ApiManagement/service/policyFragments@2022-04-01-preview"
  name      = "ndphost-header"
  parent_id = data.azurerm_api_management.apim.id

  body = jsonencode({
    properties = {
      description = "Setting header about ndphost"
      format      = "rawxml"
      value       = local.ndphost_header_file
    }
  })

  lifecycle {
    ignore_changes = [output]
  }
}

# NDP TARGET header fragment
resource "terraform_data" "sha256_ndptarget_header" {
  input = sha256(local.ndptarget_header_file)
}
resource "azapi_resource" "ndptarget_header" {
  type      = "Microsoft.ApiManagement/service/policyFragments@2022-04-01-preview"
  name      = "ndptarget-header"
  parent_id = data.azurerm_api_management.apim.id

  body = jsonencode({
    properties = {
      description = "Setting header about ndptarget"
      format      = "rawxml"
      value       = local.ndptarget_header_file
    }
  })

  lifecycle {
    ignore_changes = [output]
  }
}

# PaymentStatus caller query parameter fragment
resource "terraform_data" "sha256_paymentStatus_caller" {
  input = sha256(local.paymentStatus_caller_file)
}

# The fragment is used into paymentStatus api policy in:
# - node-technical-support
# - node for ecommerce
resource "azapi_resource" "paymentStatus_caller" {
  type      = "Microsoft.ApiManagement/service/policyFragments@2022-04-01-preview"
  name      = "paymentStatus-caller"
  parent_id = data.azurerm_api_management.apim.id

  body = jsonencode({
    properties = {
      description = "Setting query parameter about paymentStatus caller"
      format      = "rawxml"
      value       = local.paymentStatus_caller_file
    }
  })

  lifecycle {
    ignore_changes = [output]
  }
}