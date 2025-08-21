# Create a virtual network 
resource "azurerm_virtual_network" "name" {
  resource_group_name = var.azurerm_resource_group_name
  location            = var.Resource_location
  name                = var.Vnet_name
  address_space       = var.address_space
}

#Create a Subnet 
resource "azurerm_subnet" "subnet" {
  name                 = var.subnet_name
  virtual_network_name = azurerm_virtual_network.name.name
  resource_group_name  = var.azurerm_resource_group_name
  address_prefixes     = var.address_prefixes

}

#Public Ip address
resource "azurerm_public_ip" "name" {
  name                = var.public_ip_name
  resource_group_name = var.azurerm_resource_group_name
  location            = var.Resource_location
  allocation_method   = "Static"
  sku                 = "Standard"

}

#Network security group 
resource "azurerm_network_security_group" "NSG" {
  name                = var.NSG_name
  location            = var.Resource_location
  resource_group_name = var.azurerm_resource_group_name

  security_rule {
    name                       = "Allow-SSH"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "Deny-All-Inbound"
    priority                   = 4096
    direction                  = "Inbound"
    access                     = "Deny"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "Allow-All-Outbound"
    priority                   = 100
    direction                  = "Outbound"
    access                     = "Allow"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

#Subnet_network_security_group_association
resource "azurerm_subnet_network_security_group_association" "name" {
  subnet_id                 = azurerm_subnet.subnet.id
  network_security_group_id = azurerm_network_security_group.NSG.id
}

#Nat_gateway
resource "azurerm_nat_gateway" "name" {
  name                = var.NAT_gateway_name
  location            = var.Resource_location
  resource_group_name = var.azurerm_resource_group_name
  sku_name            = "Standard"
}

#Nat Gateway Public ip association
resource "azurerm_nat_gateway_public_ip_association" "name" {
  nat_gateway_id       = azurerm_nat_gateway.name.id
  public_ip_address_id = azurerm_public_ip.name.id
}
