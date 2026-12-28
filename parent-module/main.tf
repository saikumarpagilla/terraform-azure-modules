
module "resource_group" {
  source = "../modules/resource-group"

  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags
}

module "vnet" {
  source = "../modules/vnet"

  vnet_name           = var.vnet_name
  location            = module.resource_group.location
  resource_group_name = module.resource_group.resource_group_name
  address_space       = var.address_space
  tags                = var.tags
}

module "subnet" {
  source = "../modules/subnet"

  subnet_name         = var.subnet_name
  resource_group_name = module.resource_group.resource_group_name
  vnet_name           = module.vnet.vnet_name
  address_prefixes    = var.subnet_address_prefixes
}

module "nsg" {
  source = "../modules/nsg"

  nsg_name            = var.nsg_name
  location            = module.resource_group.location
  resource_group_name = module.resource_group.resource_group_name
  ssh_source_address  = var.ssh_source_address
  tags                = var.tags
}

module "nic" {
  source = "../modules/nic"

  nic_name            = var.nic_name
  location            = module.resource_group.location
  resource_group_name = module.resource_group.resource_group_name
  subnet_id           = module.subnet.subnet_id
  nsg_id              = module.nsg.nsg_id
  tags                = var.tags
}

module "vm" {
  source = "../modules/vm"

  vm_name                      = var.vm_name
  resource_group_name          = module.resource_group.resource_group_name
  location                     = module.resource_group.location
  vm_size                      = var.vm_size
  admin_username               = var.admin_username
  ssh_public_key               = var.ssh_public_key
  nic_id                       = module.nic.nic_id
  os_disk_storage_account_type = var.os_disk_storage_account_type
  tags                         = var.tags
}

module "disk" {
  source = "../modules/disk"

  disk_name            = var.disk_name
  location             = module.resource_group.location
  resource_group_name  = module.resource_group.resource_group_name
  virtual_machine_id   = module.vm.vm_id
  storage_account_type = var.data_disk_storage_account_type
  disk_size_gb         = var.disk_size_gb
  lun                  = 0
  caching              = "ReadWrite"
  tags                 = var.tags
}
