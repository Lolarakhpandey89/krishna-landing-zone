rg_map = {
  rg1 = {
    name     = "krishna-rg1"
    location = "central india"
  }
}
storage_account_map = {
  stg1 = {
    name                     = "krishnastorage2026x91"
    resource_group_name      = "krishna-rg1"
    location                 = "central india"
    account_tier             = "Standard"
    account_replication_type = "GRS"
  }
}
pip_map = {
  pip-1 = {
    name                = "frontend-pip"
    resource_group_name = "krishna-rg1"
    location            = "central india"
    allocation_method   = "Static"
  }
  pip-2 = {
    name                = "backend-pip"
    resource_group_name = "krishna-rg1"
    location            = "central india"
    allocation_method   = "Static"
  }
}
bastion_map = {
  bastion = {
    name                 = "bastion-1"
    location             = "central india"
    resource_group_name  = "krishna-rg1"
    virtual_network_name = "mohan-vents"
    subnet_name          = ""
  }
}
vnet_map = {
  vnet1 = {
    name                = "mohan-vents"
    location            = "central india"
    resource_group_name = "krishna-rg1"

    subnets = {
      frontend-subnet = {
        name             = "frontend_subnet"
        address_prefixes = ["10.0.1.0/24"]
      }

      backend-subnet = {
        name             = "backend_subnet"
        address_prefixes = ["10.0.2.0/24"]
      }
      # bastion-subnet = {
      #   name             = "AzureBastionSubnet"
      #   address_prefixes = ["10.0.1.0/24"]
      # }
    }
  }
}

nic_vm_map = {
  vm1 = {
    name                 = "nic1"
    location             = "central india"
    resource_group_name  = "krishna-rg1"
    subnet_name          = "frontend_subnet"
    virtual_network_name = "mohan-vents"
    vm_name              = "frontend-vm"
    pip_name             = "frontend-pip"
    size                 = "Standard_B2s_v2"
    admin_username       = "lolarakhpandey"
    admin_password       = "lolarakh@123456"

  }
  vm2 = {
    name                 = "nic2"
    location             = "central india"
    resource_group_name  = "krishna-rg1"
    subnet_name          = "backend_subnet"
    virtual_network_name = "mohan-vents"
    vm_name              = "backend-vm"
    pip_name             = "backend-pip"
    size                 = "Standard_B2s_v2"
    admin_username       = "lolarakhpandey"
    admin_password       = "lolarakh@123456"
  }
}
