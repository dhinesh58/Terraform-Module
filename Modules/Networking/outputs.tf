output "VNet_id" {
  value = azurerm_virtual_network.name.id
}
output "NSG_id" {
  value = azurerm_network_security_group.NSG.id
}

output "Vnet_name" {
  value = azurerm_virtual_network.name.name
}
output "subnet_id" {
  value = azurerm_subnet.subnet.id
}

output "public_ip_address_id" {
  value = azurerm_public_ip.name.id
}
