resource "azurerm_resource_group" "name1" {
  name     = "cannrg"
  location = "central india"
}


resource "azurerm_virtual_network" "vnet1" {
  name                = "vnet00"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.name1.location
  resource_group_name = azurerm_resource_group.name1.name
}

resource "azurerm_subnet" "sub6" {
  name                 = "sub00"
  address_prefixes     = ["10.0.1.0/24"]
  resource_group_name  = azurerm_resource_group.name1.name
  virtual_network_name = azurerm_virtual_network.vnet1.name

}

resource "azurerm_public_ip" "pip1" {
  name                = "pip90"
  location            = azurerm_resource_group.name1.location
  resource_group_name = azurerm_resource_group.name1.name
  allocation_method   = "Static"

}

resource "azurerm_network_interface" "nic2" {
  name                = "nic99"
  location            = azurerm_resource_group.name1.location
  resource_group_name = azurerm_resource_group.name1.name
  ip_configuration {
    name                          = "ipc3"
    subnet_id                     = azurerm_subnet.sub6.id
    public_ip_address_id          = azurerm_public_ip.pip1.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "vm88" {
  name                            = "vm888"
  location                        = azurerm_resource_group.name1.location
  resource_group_name             = azurerm_resource_group.name1.name
  size                            = "Standard_D2s_v3"
  admin_username                  = "userme"
  admin_password                  = "Yahya23"
  disable_password_authentication = "false"
  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
  network_interface_ids = [azurerm_network_interface.nic2.id]
  os_disk {
    name = "dskcann"
    caching = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
}





