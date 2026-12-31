module "resource_group" {
  source         = "../../modules/azurerm_resource group"
  resource_group = var.resource_group
}

module "virtual_network" {
  depends_on      = [module.resource_group]
  source          = "../../modules/azurerm_virtual network"
  virtual_network = var.virtual_network
}

module "subnet" {
  depends_on = [module.virtual_network]
  source     = "../../modules/azurerm_subnet"
  subnet     = var.subnet
}

module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_public_ip"
  public_ip  = var.public_ip
}

module "network_security_group" {
  depends_on             = [module.resource_group]
  source                 = "../../modules/azurerm_network_security_group"
  network_security_group = var.network_security_group
}

module "network_interface" {
  depends_on        = [module.subnet, module.public_ip, module.network_security_group]
  source            = "../../modules/azurerm_network_interface"
  network_interface = var.network_interface
}

module "virtual_machine" {
  depends_on      = [module.network_interface]
  source          = "../../modules/azurerm_virtual machine"
  virtual_machine = var.virtual_machine
}
