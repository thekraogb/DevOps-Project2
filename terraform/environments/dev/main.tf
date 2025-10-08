provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}

resource "azurerm_resource_group" "rg" {
  name     = "${var.prefix}-rg-dev"
  location = var.location
}

# Example resource: storage for dev app
resource "azurerm_storage_account" "dev" {
  name                     = "${var.prefix}devstore${random_string.suffix.result}"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  min_tls_version          = "TLS1_2"
}

resource "random_string" "suffix" {
  length  = 6
  upper   = false
  special = false
}
