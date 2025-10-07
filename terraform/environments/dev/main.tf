terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>4.26.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "group2-rg-tfstate"
    storage_account_name = "group2storage5ls2tn"
    container_name       = "tfstate"
    key                  = "infra/dev/terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = "80646857-9142-494b-90c5-32fea6acbc41"
}

resource "random_string" "suffix" {
  length  = 6
  upper   = false
  special = false
}

resource "azurerm_storage_account" "rg" {
  name                     = "devstorage${random_string.suffix.result}"
  resource_group_name      = "group2-rg-tfstate" # reuse backend RG
  location                 = "UAE North"
  account_tier             = "Standard"
  account_replication_type = "LRS"
  min_tls_version          = "TLS1_2"
}
