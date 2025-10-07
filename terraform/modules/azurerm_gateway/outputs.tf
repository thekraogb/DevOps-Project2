resource "azurerm_public_ip" "agw_ip" {
  name                = "${var.name_prefix}-pip"
  resource_group_name = var.resource_group_name
  location            = var.location
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

output "public_ip_id" {
  value = azurerm_public_ip.agw_ip.id
}

output "public_ip_address" {
  value = azurerm_public_ip.agw_ip.ip_address
}
