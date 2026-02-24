############################################
# PUBLIC IP
############################################

resource "azurerm_public_ip" "agent_ip" {
  name                = "devops-agent-public-ip"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  allocation_method   = "Static"
  sku                 = "Standard"
}

############################################
# NETWORK SECURITY GROUP
############################################

resource "azurerm_network_security_group" "agent_nsg" {
  name                = "devops-agent-nsg"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  security_rule {
    name                       = "AllowSSH"
    priority                   = 1000
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"

    source_port_range         = "*"
    destination_port_range    = "22"

    source_address_prefix     = "*"
    destination_address_prefix = "*"
  }
}

############################################
# NETWORK INTERFACE
############################################

resource "azurerm_network_interface" "agent_nic" {
  name                = "devops-agent-nic"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.vm.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.agent_ip.id
  }
}

############################################
# ASSOCIATE NSG WITH NIC
############################################

resource "azurerm_network_interface_security_group_association" "agent_assoc" {
  network_interface_id      = azurerm_network_interface.agent_nic.id
  network_security_group_id = azurerm_network_security_group.agent_nsg.id
}

############################################
# LINUX VIRTUAL MACHINE
############################################

resource "azurerm_linux_virtual_machine" "agent" {

  name                = "devops-agent-vm"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  size = "Standard_D2s_v3"

  admin_username = var.admin_username

  network_interface_ids = [
    azurerm_network_interface.agent_nic.id
  ]

  disable_password_authentication = true

  admin_ssh_key {
    username   = var.admin_username
    public_key = file(var.public_key_path)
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