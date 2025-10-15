data "terraform_remote_state" "main_infra" {
  backend = "azurerm"

  config = {
   resource_group_name = "group2-rg-tfstate"
   storage_account_name = "group2storageanesed"
   container_name = "tfstate"
   key = "terraform.tfstate"
  }
}

module "vm" {
  source              = "./modules/azurerm_vm"
  name_prefix         = "sq"
  location            = data.terraform_remote_state.main_infra.outputs.location
  resource_group_name = data.terraform_remote_state.main_infra.outputs.resource_group_name
  admin_username      = local.vm.admin_username
  admin_password      = local.vm.admin_password
  subnet_id           = data.terraform_remote_state.main_infra.outputs.vm_subnet_id
  vm_size             = "Standard_B2s"
  tags                = local.tags
}