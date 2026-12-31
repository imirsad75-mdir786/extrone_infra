resource "azurerm_public_ip" "example" {
  for_each            = var.public_ip
  name                = each.value.public_ip_name
  resource_group_name = each.value.resource_group_name
  location            = each.value.public_ip_location
  allocation_method   = each.value.allocation_method
  sku                 = each.value.sku
}
