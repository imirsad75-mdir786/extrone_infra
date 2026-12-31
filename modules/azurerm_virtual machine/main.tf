data "azurerm_network_interface" "example" {
  for_each            = var.virtual_machine
  name                = each.value.network_interface_name
  resource_group_name = each.value.resource_group_name
}

resource "azurerm_linux_virtual_machine" "example" {
  for_each                        = var.virtual_machine
  name                            = each.value.virtual_machine_name
  resource_group_name             = each.value.resource_group_name
  location                        = each.value.virtual_machine_location
  size                            = each.value.size
  admin_username                  = each.value.admin_username
  admin_password                  = each.value.admin_password
  disable_password_authentication = false
  network_interface_ids           = [data.azurerm_network_interface.example[each.key].id]

  os_disk {
    caching              = each.value.os_disk_caching
    storage_account_type = each.value.os_disk_storage_account_type
  }

  source_image_reference {
    publisher = each.value.image_publisher
    offer     = each.value.image_offer
    sku       = each.value.image_sku
    version   = each.value.image_version
  }
}
