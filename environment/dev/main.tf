module "azurerm_resource_group" {
  source = "../module/resource_group"
  rg_map = var.rg_map

}
module "azurerm_storage_account" {
  source              = "../module/storage_account"
  depends_on          = [module.azurerm_resource_group]
  storage_account_map = var.storage_account_map

}
module "azurerm_public_ip" {
  source = "../module/pip"
  depends_on = [module.azurerm_resource_group,
  module.azurerm_storage_account, ]
  pip_map = var.pip_map
}
module "azurerm_vertual_network" {
  source = "../module/networking"
  depends_on = [module.azurerm_resource_group,
  module.azurerm_public_ip, ]
  vnet_map = var.vnet_map
}

module "azurerm_linux_vertual_machine" {
  source = "../module/compute"
  depends_on = [module.azurerm_resource_group,
    module.azurerm_storage_account,
    module.azurerm_vertual_network,
  module.azurerm_public_ip, ]
  nic_vm_map = var.nic_vm_map
}

# module "azurerm_bastion_host" {
#   source = "../module/bastion"
#   depends_on = [module.azurerm_resource_group,
#    module.azurerm_vertual_network ,
#    module.azurerm_public_ip,
#    module.azurerm_storage_account,
#   module.azurerm_linux_vertual_machine, ]
#   bastion_map = var.bastion_map
# }