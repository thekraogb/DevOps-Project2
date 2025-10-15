output "vm_id" {
  value = azurerm_virtual_machine.sq_vm.id
}

output "vm_public_ip" {
  value = azurerm_public_ip.main.ip_address
}