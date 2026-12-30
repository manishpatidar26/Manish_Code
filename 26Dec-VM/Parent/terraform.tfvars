parent_rg = {
  rg1 = {
    name     = "rg-manish"
    location = "centralindia"
  }
}

parent_vnet = {

  vnet1 = {
    name                = "vent-manish"
    location            = "centralindia"
    resource_group_name = "rg-manish"
    address_space       = ["10.0.0.0/16"]

  }
}

parent_subnet = {
  subnet1 = {
    name                 = "frontend_subnet"
    resource_group_name  = "rg-manish"
    virtual_network_name = "vent-manish"
    address_prefixes     = ["10.0.1.0/24"]
  }
  # subnet2 = {
  #   name                 = "backend_subnet"
  #   resource_group_name  = "rg-manish"
  #   virtual_network_name = "vent-manish"
  #   address_prefixes     = ["10.0.2.0/24"]
  # }
  # subnet3 = {
  #   name                 = "database_subnet"
  #   resource_group_name  = "rg-manish"
  #   virtual_network_name = "vent-manish"
  #   address_prefixes     = ["10.0.3.0/24"]
  # }

}

parent_pip = {
  pip1 = {
    name                = "pip_frontend"
    resource_group_name = "rg-manish"
    location            = "centralindia"
    allocation_method   = "Static"
  }
  # pip2 = {
  #   name                = "pip_backend"
  #   resource_group_name = "rg-manish"
  #   location            = "centralindia"
  #   allocation_method   = "Static"
  # }
  # pip3 = {
  #   name                = "pip_database"
  #   resource_group_name = "rg-manish"
  #   location            = "centralindia"
  #   allocation_method   = "Static"
  # }
}

parent_nsg = {
  nsg1 = {
    name                = "nsg_frontend"
    location            = "centralindia"
    resource_group_name = "rg-manish"


    rule_name                  = "allow_http"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

    nsg2 = {
    name                = "allow_ssh"
    location            = "centralindia"
    resource_group_name = "rg-manish"


    rule_name                  = "test1"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  # nsg2 = {
  #   name                = "nsg_backend"
  #   location            = "centralindia"
  #   resource_group_name = "rg-manish"


  #   rule_name                  = "test2"
  #   priority                   = 100
  #   direction                  = "Inbound"
  #   access                     = "Allow"
  #   protocol                   = "Tcp"
  #   source_port_range          = "*"
  #   destination_port_range     = "80"
  #   source_address_prefix      = "*"
  #   destination_address_prefix = "*"
  # }
  # nsg3 = {
  #   name                = "nsg_database"
  #   location            = "centralindia"
  #   resource_group_name = "rg-manish"


  #   rule_name                  = "test3"
  #   priority                   = 100
  #   direction                  = "Inbound"
  #   access                     = "Allow"
  #   protocol                   = "Tcp"
  #   source_port_range          = "*"
  #   destination_port_range     = "80"
  #   source_address_prefix      = "*"
  #   destination_address_prefix = "*"
  # }

}

parent_nic = {
  nic1 = {
    name                 = "frontend-nic"
    location             = "centralindia"
    resource_group_name  = "rg-manish"
    virtual_network_name = "vent-manish"

    ip_cong_name                  = "front_ip"
    private_ip_address_allocation = "Dynamic"
    subnet_name                   = "frontend_subnet"
    ip_name                       = "pip_frontend"
  }

  # nic2 = {
  #   name                 = "backend-nic"
  #   location             = "centralindia"
  #   resource_group_name  = "rg-manish"
  #   virtual_network_name = "vent-manish"

  #   ip_cong_name                  = "back_ip"
  #   private_ip_address_allocation = "Dynamic"
  #   subnet_name                   = "backend_subnet"
  #   ip_name                       = "pip_backend"

  # }
  # nic3 = {
  #   name                 = "database-nic"
  #   location             = "centralindia"
  #   resource_group_name  = "rg-manish"
  #   virtual_network_name = "vent-manish"

  #   ip_cong_name                  = "database_ip"
  #   private_ip_address_allocation = "Dynamic"
  #   subnet_name                   = "database_subnet"
  #   ip_name                       = "pip_database"
  # }
}

parent_vm = {
  vm1 = {
  name                = "frontend-vm"
  resource_group_name =  "rg-manish"
  location            = "centralindia"
  size                =  "Standard_D2lds_v6"

  admin_username                  = "azureuser"
  admin_password                  = "Anandbhai@123"
  disable_password_authentication = false
  nic_name =  "frontend-nic"


  os_disk = {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference = {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }
  
}

# vm2 = {
#   name                = "backend-vm"
#   resource_group_name =  "rg-manish"
#   location            = "centralindia"
#   size                =  "Standard_D2lds_v6"

#   admin_username                  = "azureuser"
#   admin_password                  = "Anandbhai@123"
#   disable_password_authentication = false
#   nic_name =  "backend-nic"


#   os_disk = {
#     caching              = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#   }

#   source_image_reference = {
#     publisher = "Canonical"
#     offer     = "ubuntu-24_04-lts"
#     sku       = "server"
#     version   = "latest"
#   }
  
# }

# vm3 = {
#   name                = "database-vm"
#   resource_group_name =  "rg-manish"
#   location            = "centralindia"
#   size                =  "Standard_D2lds_v6"

#   admin_username                  = "azureuser"
#   admin_password                  = "Anandbhai@123"
#   disable_password_authentication = false
#   nic_name =  "database-nic"


#   os_disk = {
#     caching              = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#   }

#   source_image_reference = {
#     publisher = "Canonical"
#     offer     = "ubuntu-24_04-lts"
#     sku       = "server"
#     version   = "latest"
#   }
  
# }
}