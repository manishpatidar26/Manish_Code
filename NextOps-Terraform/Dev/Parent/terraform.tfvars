parent_rg = {
  rg1 = {
    name     = "rg-nextops-dev-01"
    location = "centralindia"
  }
}

parent_vnet = {

  vnet1 = {
    name                = "vnet-nextops-dev-01"
    location            = "centralindia"
    resource_group_name = "rg-nextops-dev-01"
    address_space       = ["10.0.0.0/16"]

  }
}

parent_subnet = {
  subnet1 = {
    name                 = "snet-nextops-dev-fe-01"
    resource_group_name  = "rg-nextops-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"
    address_prefixes     = ["10.0.1.0/24"]
  }
  subnet2 = {
    name                 = "snet-nextops-dev-be-01"
    resource_group_name  = "rg-nextops-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"
    address_prefixes     = ["10.0.2.0/24"]
  }
  subnet3 = {
    name                 = "snet-nextops-dev-db-01"
    resource_group_name  = "rg-nextops-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"
    address_prefixes     = ["10.0.3.0/24"]
  }

}

parent_pip = {
  pip1 = {
    name                = "pip-nextops-dev-fe-01"
    resource_group_name = "rg-nextops-dev-01"
    location            = "centralindia"
    allocation_method   = "Static"
  }
  pip2 = {
    name                = "pip-nextops-dev-be-01"
    resource_group_name = "rg-nextops-dev-01"
    location            = "centralindia"
    allocation_method   = "Static"
  }
  pip3 = {
    name                = "pip-nextops-dev-db-01"
    resource_group_name = "rg-nextops-dev-01"
    location            = "centralindia"
    allocation_method   = "Static"
  }
}

parent_nsg = {
  nsg1 = {
    name                = "nsg-nextops-dev-fe-01"
    location            = "centralindia"
    resource_group_name = "rg-nextops-dev-01"

    security_rules = {
      rule1 = {
        rule_name                  = "Allow-HTTP"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }

      rule2 = {
        rule_name                  = "Allow-SSH"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }

  nsg2 = {
    name                = "nsg-nextops-dev-be-01"
    location            = "centralindia"
    resource_group_name = "rg-nextops-dev-01"

    security_rules = {
      rule1 = {
        rule_name                  = "Allow-HTTP"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }

      rule2 = {
        rule_name                  = "Allow-SSH"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }

  nsg3 = {
    name                = "nsg-nextops-dev-db-01"
    location            = "centralindia"
    resource_group_name = "rg-nextops-dev-01"

    security_rules = {
      rule1 = {
        rule_name                  = "Allow-HTTP"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }

      rule2 = {
        rule_name                  = "Allow-SSH"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }
}

parent_nic = {
  nic1 = {
    name                 = "nic-nextops-dev-fe-01"
    location             = "centralindia"
    resource_group_name  = "rg-nextops-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"

    ip_cong_name                  = "front_ip"
    private_ip_address_allocation = "Dynamic"
    subnet_name                   = "snet-nextops-dev-fe-01"
    ip_name                       = "pip-nextops-dev-fe-01"
  }

  nic2 = {
    name                 = "nic-nextops-dev-be-01"
    location             = "centralindia"
    resource_group_name  = "rg-nextops-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"

    ip_cong_name                  = "back_ip"
    private_ip_address_allocation = "Dynamic"
    subnet_name                   = "snet-nextops-dev-be-01"
    ip_name                       = "pip-nextops-dev-be-01"

  }
  nic3 = {
    name                 = "nic-nextops-dev-db-01"
    location             = "centralindia"
    resource_group_name  = "rg-nextops-dev-01"
    virtual_network_name = "vnet-nextops-dev-01"

    ip_cong_name                  = "database_ip"
    private_ip_address_allocation = "Dynamic"
    subnet_name                   = "snet-nextops-dev-db-01"
    ip_name                       = "pip-nextops-dev-db-01"
  }
}

parent_vm = {
  vm1 = {
  name                = "vm-nextops-dev-fe-01"
  resource_group_name =  "rg-nextops-dev-01"
  location            = "centralindia"
  size                =  "Standard_D2lds_v6"

  admin_username                  = "azureuser"
  admin_password                  = "Rudransh@123"
  disable_password_authentication = false
  nic_name =  "nic-nextops-dev-fe-01"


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

vm2 = {
  name                = "vm-nextops-dev-be-01"
  resource_group_name =  "rg-nextops-dev-01"
  location            = "centralindia"
  size                =  "Standard_D2lds_v6"

  admin_username                  = "azureuser"
  admin_password                  = "Rudransh@123"
  disable_password_authentication = false
  nic_name =  "nic-nextops-dev-be-01"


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

vm3 = {
  name                = "vm-nextops-dev-db-01"
  resource_group_name =  "rg-nextops-dev-01"
  location            = "centralindia"
  size                =  "Standard_D2lds_v6"

  admin_username                  = "azureuser"
  admin_password                  = "Rudransh@123"
  disable_password_authentication = false
  nic_name =  "nic-nextops-dev-db-01"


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
}
