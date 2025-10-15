locals {
  resource_group_name = "rg-group2"
  vnet_name           = "vnet-group2"
  location            = "UAE North"

  tags = {
    bootcamp = "devops-group2"
  }

  address_space = ["10.0.0.0/16"]

  subnet = {
    db_subnet = {
      address_space = ["10.0.0.0/24"]
    }
    containers_subnet = {
      address_space = ["10.0.2.0/23"]
    }
    agw_subnet = {
      address_space = ["10.0.4.0/24"]
    }
    vm_subnet = {
      address_space = ["10.0.1.0/24"]
      nsg_rules = [
        {
          name                       = "AllowPort9000"
          priority                   = 110
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "9000"
          source_address_prefix      = "*"
          destination_address_prefix = "*"
        },
        {
          name                       = "AllowAllInbound"
          priority                   = 100
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "*"
          source_port_range          = "*"
          destination_port_range     = "*"
          source_address_prefix      = "*"
          destination_address_prefix = "*"

      }]
    }
  }

  sql = {
    db_name        = "burgerbuilder"
    admin_user     = "sqladmin"
    admin_password = "StrongP@ssw0rd123!"
    db_port        = 1433
  }

  frontend_image = "khalidharbi/burger-frontend2:latest"
  backend_image  = "khalidharbi/burger-backend2:latest"
}
