resource_group = {
  rg1 = {
    resource_group_name     = "rg-extron-prod"
    resource_group_location = "Central India"
  }
}

virtual_network = {
  vnet1 = {
    virtual_network_name     = "vnet-extron-prod"
    virtual_network_location = "Central India"
    resource_group_name      = "rg-extron-prod"
    address_space            = ["10.2.0.0/16"]
  }
}

subnet = {
  subnet1 = {
    subnet_name          = "snet-extron-prod"
    resource_group_name  = "rg-extron-prod"
    virtual_network_name = "vnet-extron-prod"
    address_prefixes     = ["10.2.1.0/24"]
  }
}

public_ip = {
  pip1 = {
    public_ip_name      = "pip-extron-prod"
    resource_group_name = "rg-extron-prod"
    public_ip_location  = "Central India"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

network_security_group = {
  nsg1 = {
    network_security_group_name     = "nsg-extron-prod"
    resource_group_name             = "rg-extron-prod"
    network_security_group_location = "Central India"
    rule_name                       = "Allow-SSH"
    priority                        = 100
    direction                       = "Inbound"
    access                          = "Allow"
    protocol                        = "Tcp"
    source_port_range               = "*"
    destination_port_range          = "22"
    source_address_prefix           = "*"
    destination_address_prefix      = "*"
  }
}

network_interface = {
  nic1 = {
    network_interface_name        = "nic-extron-prod"
    resource_group_name           = "rg-extron-prod"
    network_interface_location    = "Central India"
    ip_configuration_name         = "internal"
    private_ip_address_allocation = "Dynamic"
    virtual_network_name          = "vnet-extron-prod"
    subnet_name                   = "snet-extron-prod"
    public_ip_name                = "pip-extron-prod"
    network_security_group_name   = "nsg-extron-prod"
  }
}

virtual_machine = {
  vm1 = {
    virtual_machine_name         = "vm-extron-prod"
    resource_group_name          = "rg-extron-prod"
    virtual_machine_location     = "Central India"
    size                         = "Standard_B2s"
    admin_username               = "azureuser"
    admin_password               = "CHANGE_ME_P@ssw0rd123!"
    network_interface_name       = "nic-extron-prod"
    os_disk_caching              = "ReadWrite"
    os_disk_storage_account_type = "Standard_LRS"
    image_publisher              = "Canonical"
    image_offer                  = "0001-com-ubuntu-server-jammy"
    image_sku                    = "22_04-lts"
    image_version                = "latest"
  }
}
