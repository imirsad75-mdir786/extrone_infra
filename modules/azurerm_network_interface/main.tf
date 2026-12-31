data "azurerm_subnet" "example" {
  for_each             = var.network_interface
  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

data "azurerm_public_ip" "example" {
  for_each            = var.network_interface
  name                = each.value.public_ip_name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_network_security_group" "example" {
  for_each            = var.network_interface
  name                = each.value.network_security_group_name
  resource_group_name = each.value.resource_group_name
}

resource "azurerm_network_interface" "example" {
  for_each            = var.network_interface
  name                = each.value.network_interface_name
  location            = each.value.network_interface_location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = each.value.ip_configuration_name
    subnet_id                     = data.azurerm_subnet.example[each.key].id
    private_ip_address_allocation = each.value.private_ip_address_allocation
    public_ip_address_id          = data.azurerm_public_ip.example[each.key].id
  }
}

resource "azurerm_network_interface_security_group_association" "example" {
  for_each                  = var.network_interface
  network_interface_id      = azurerm_network_interface.example[each.key].id
  network_security_group_id = data.azurerm_network_security_group.example[each.key].id
}
