resource "azurerm_virtual_network" "vnet-1" {
    for_each = var.vnet_map
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  address_space       = ["10.0.0.0/16"]
  dns_servers         = ["10.0.0.4", "10.0.0.5"]

   dynamic "subnet" {
    for_each = each.value.subnets
    content {
      name = subnet.value.name
      address_prefixes = subnet.value.address_prefixes
    }
     
   }
    }
