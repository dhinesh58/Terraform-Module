# Create A resource group 
resource "azurerm_resource_group" "name" {
  name     = var.azurerm_resource_group_name
  location = var.Resource_location
}
