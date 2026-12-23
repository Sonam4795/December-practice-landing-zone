terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "dev-rg"
    storage_account_name = "devstg123456"
    container_name       = "devstgcontainer"
    key                  = "terraform.tfstate"

  }
}

provider "azurerm" {
  features {}

  subscription_id = "977b8a30-6ae3-4516-9b93-9e714bf40b10"
  tenant_id       = "76d10477-9a54-45e2-94f9-88fc36fa5f18"
}