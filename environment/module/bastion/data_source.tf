# data "azurerm_subnet" "datasubnet_block" {
#     for_each = var.bastion_map
#  name = each.value.subnet_name
#  virtual_network_name = each.value.virtual_network_name
#  resource_group_name = each.value.resource_group_name
  
# }
# data "azurerm_public_ip" "datapublic_ip_block" {
#     for_each = var.bastion_map
#  name = each.value.pulic_ip_name
#  resource_group_name = each.value.resource_group_name
  
# }