terraform {
  backend "azurerm" {
    resource_group_name  = "group2-rg-tfstate"
    storage_account_name = "group2storage5ls2tn"
    container_name       = "tfstate"
    key                  = "infra/terraform.tfstate"
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.26.0"
    }
  }
}
