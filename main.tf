provider "azurerm" {
  features {
    
  }
}
resource "azurerm_resource_group" "trg01" {
  name = "rgPIP01"
  location = "eastus"
}

resource "azurerm_public_ip" "tpip01" {
  allocation_method = "Dynamic"
  location = azurerm_resource_group.trg01.location
  name = "PIP01"
  resource_group_name = azurerm_resource_group.trg01.name
  sku = "Basic"
  depends_on = [ azurerm_resource_group.trg01]
  lifecycle {
    create_before_destroy = false
  }
}


resource "azurerm_public_ip" "tpip02" {
  allocation_method = "Static"
  location = azurerm_resource_group.trg01.location
  name = "PIP02"
  resource_group_name = azurerm_resource_group.trg01.name
  sku = "Standard"
}