
output "resource_group_id" {
  value = module.resource_group.resource_group_id
}

output "vnet_id" {
  value = module.vnet.vnet_id
}

output "subnet_id" {
  value = module.subnet.subnet_id
}

output "nsg_id" {
  value = module.nsg.nsg_id
}

output "nic_id" {
  value = module.nic.nic_id
}

output "vm_id" {
  value = module.vm.vm_id
}

output "vm_name" {
  value = module.vm.vm_name
}

output "vm_private_ip" {
  value = module.nic.private_ip_address
}

output "disk_id" {
  value = module.disk.disk_id
}
