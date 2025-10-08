output "backend_config" {
  description = "Configuration values to use in environment backend blocks"
  value = {
    resource_group_name  = azurerm_resource_group.rg.name
    storage_account_name = azurerm_storage_account.sa.name
    container_name       = azurerm_storage_container.container.name
    key                  = "infra/terraform.tfstate"
  }
}
