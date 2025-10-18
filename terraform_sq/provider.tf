terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.26.0"
    }
  }

  backend "azurerm" {
   resource_group_name = "group2-rg-tfstate"
   storage_account_name = "group2storageanesed"
   container_name = "tfstate"
   key = "vm-terraform.tfstate"
  }
}

provider "azurerm" {
  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
      }
  }
  subscription_id = "80646857-9142-494b-90c5-32fea6acbc41"
}