module "RG" {
  source                      = "../../Modules/RG"
  azurerm_resource_group_name = var.azurerm_resource_group_name
  Resource_location           = var.Resource_location
}

module "Vnet" {
  source                      = "../../Modules/Networking"
  azurerm_resource_group_name = module.RG.azurerm_resource_group_name
  Resource_location           = var.Resource_location
  Vnet_name                   = var.Vnet_name
  address_space               = var.address_space
  address_prefixes            = var.address_prefixes
  subnet_name                 = var.subnet_name
  NAT_gateway_name            = var.NAT_gateway_name
  public_ip_name              = var.public_ip_name
  NIC_name                    = var.NIC_name
  NSG_name                    = var.NSG_name
}

module "Compute" {
  source                      = "../../Modules/Compute"
  azurerm_resource_group_name = module.RG.azurerm_resource_group_name
  Resource_location           = var.Resource_location
  Vnet_name                   = module.Vnet.Vnet_name
  address_space               = var.address_space
  address_prefixes            = var.address_prefixes
  subnet_name                 = var.subnet_name
  NAT_gateway_name            = var.NAT_gateway_name
  public_ip_name              = var.public_ip_name
  NIC_name                    = var.NIC_name
  NSG_name                    = var.NSG_name
  admin_username              = var.admin_username
  admin_password              = var.admin_password
  VM_name                     = var.VM_name
  Storage_account_name        = var.Storage_account_name
  size                        = var.size
  sku                         = var.sku
  publisher                   = var.publisher
  offer                       = var.offer
  public_ip_address_id        = module.Vnet.public_ip_address_id
  subnet_id                   = module.Vnet.subnet_id
}
