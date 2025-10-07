terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.26.0"
    }
  }
}

provider "azurerm" {
  features {}
    subscription_id = "80646857-9142-494b-90c5-32fea6acbc41"
}

variable "location" {
  default = "UAE North"
}

variable "prefix" {
  default = "group2"
}

resource "azurerm_resource_group" "rg" {
  name     = "${var.prefix}-rg-tfstate"
  location = var.location
}

resource "azurerm_storage_account" "sa" {
  name                     = "${var.prefix}storage${random_string.suffix.result}"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  min_tls_version          = "TLS1_2"
}

resource "azurerm_storage_container" "container" {
  name                  = "tfstate"
  storage_account_name  = azurerm_storage_account.sa.name
  container_access_type = "private"
}

resource "random_string" "suffix" {
  length  = 6
  upper   = false
  special = false
}

output "backend_config" {
  value = {
    resource_group_name  = azurerm_resource_group.rg.name
    storage_account_name = azurerm_storage_account.sa.name
    container_name       = azurerm_storage_container.container.name
    key                  = "infra/terraform.tfstate"
  }
}

