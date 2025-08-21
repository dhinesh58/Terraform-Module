#Storage account for boot Boot Diagnostics
resource "azurerm_storage_account" "bootdia" {
  name                     = var.Storage_account_name
  resource_group_name      = var.azurerm_resource_group_name
  location                 = var.Resource_location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}
#Network interface 
resource "azurerm_network_interface" "name" {
  name                = var.NIC_name
  location            = var.Resource_location
  resource_group_name = var.azurerm_resource_group_name
  ip_configuration {
    name                          = "${var.NIC_name}-NIC"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = var.public_ip_address_id
  }

}

# Windows Virtual Machine
resource "azurerm_windows_virtual_machine" "VM" {
  name                = var.VM_name
  resource_group_name = var.azurerm_resource_group_name
  location            = var.Resource_location
  size                = var.size
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  network_interface_ids = [
    azurerm_network_interface.name.id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = var.publisher
    offer     = var.offer
    sku       = var.sku
    version   = "Latest"
  }
  boot_diagnostics {
    storage_account_uri = azurerm_storage_account.bootdia.primary_blob_endpoint
  }
}
