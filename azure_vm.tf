resource "azurerm_resource_group" "sarkozy" {
  name     = "sarkozy-resources"
  location = "West Europe"
}

resource "azurerm_virtual_network" "sarkozy" {
  name                = "sarkozy-network"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.sarkozy.location
  resource_group_name = azurerm_resource_group.sarkozy.name
}

resource "azurerm_subnet" "sarkozy" {
  name                 = "internal"
  resource_group_name  = azurerm_resource_group.sarkozy.name
  virtual_network_name = azurerm_virtual_network.sarkozy.name
  address_prefixes     = ["10.0.2.0/24"]
}

resource "azurerm_public_ip" "sarkozy" {
  name                = "sarkozy-pip"
  location            = azurerm_resource_group.sarkozy.location
  resource_group_name = azurerm_resource_group.sarkozy.name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_network_interface" "sarkozy" {
  name                = "sarkozy-nic"
  location            = azurerm_resource_group.sarkozy.location
  resource_group_name = azurerm_resource_group.sarkozy.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.sarkozy.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.sarkozy.id
  }
}

resource "azurerm_linux_virtual_machine" "sarkozy" {
  name                = "sarkozy-machine"
  resource_group_name = azurerm_resource_group.sarkozy.name
  location            = azurerm_resource_group.sarkozy.location
  size                = "Standard_F2"
  admin_username      = "adminuser"
  network_interface_ids = [
    azurerm_network_interface.sarkozy.id,
  ]

  admin_ssh_key {
    username   = "adminuser"
    public_key = file("~/.ssh/id_ed25519.pub")
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}

resource "azurerm_network_security_group" "sarkozy" {
  name                = "sarkozy-nsg"
  location            = azurerm_resource_group.sarkozy.location
  resource_group_name = azurerm_resource_group.sarkozy.name

  security_rule {
    name                       = "SSH"
    priority                   = 1001
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

    security_rule {
    name                       = "HTTP"
    priority                   = 1002
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

resource "azurerm_subnet_network_security_group_association" "sarkozy" {
  subnet_id                 = azurerm_subnet.sarkozy.id
  network_security_group_id = azurerm_network_security_group.sarkozy.id
}