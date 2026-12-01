terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.16"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 3.1.0"
    }
    null = {
      source  = "hashicorp/null"
      version = "<= 3.2.3"
    }
    external = {
      source  = "hashicorp/external"
      version = "<= 2.3.4"
    }
  }

  backend "azurerm" {}
}

provider "azurerm" {
  features {
    key_vault {
      purge_soft_delete_on_destroy = false
    }
  }
}



data "azurerm_subscription" "current" {}

data "azurerm_client_config" "current" {}

# v10.55.0
module "__v4__" {
  source = "git::https://github.com/pagopa/terraform-azurerm-v4?ref=bb5e4a3ab39d180d727ead6ae0cec90337be094c"
}


