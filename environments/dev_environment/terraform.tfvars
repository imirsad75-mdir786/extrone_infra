resource_group = {
  rg1 = {
    resource_group_name     = "rg-extron-dev"
    resource_group_location = "Central India"
  }
}

virtual_network = {
  vnet1 = {
    virtual_network_name     = "vnet-extron-dev"
    virtual_network_location = "Central India"
    resource_group_name      = "rg-extron-dev"
    address_space            = ["10.0.0.0/16"]
  }
}

subnet = {
  subnet1 = {
    subnet_name          = "snet-extron-dev"
    resource_group_name  = "rg-extron-dev"
    virtual_network_name = "vnet-extron-dev"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

public_ip = {
  pip1 = {
    public_ip_name      = "pip-extron-dev"
    resource_group_name = "rg-extron-dev"
    public_ip_location  = "Central India"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

network_security_group = {
  nsg1 = {
    network_security_group_name     = "nsg-extron-dev"
    resource_group_name             = "rg-extron-dev"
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
    network_interface_name        = "nic-extron-dev"
    resource_group_name           = "rg-extron-dev"
    network_interface_location    = "Central India"
    ip_configuration_name         = "internal"
    private_ip_address_allocation = "Dynamic"
    virtual_network_name          = "vnet-extron-dev"
    subnet_name                   = "snet-extron-dev"
    public_ip_name                = "pip-extron-dev"
    network_security_group_name   = "nsg-extron-dev"
  }
}

virtual_machine = {
  vm1 = {
    virtual_machine_name         = "vm-extron-dev"
    resource_group_name          = "rg-extron-dev"
    virtual_machine_location     = "Central India"
    size                         = "Standard_B1s"
    admin_username               = "azureuser"
    admin_password               = "CHANGE_ME_P@ssw0rd123!"
    network_interface_name       = "nic-extron-dev"
    os_disk_caching              = "ReadWrite"
    os_disk_storage_account_type = "Standard_LRS"
    image_publisher              = "Canonical"
    image_offer                  = "0001-com-ubuntu-server-jammy"
    image_sku                    = "22_04-lts"
    image_version                = "latest"
  }
}
