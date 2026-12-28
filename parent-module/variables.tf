
variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "vnet_name" {
  type = string
}

variable "address_space" {
  type = list(string)
}

variable "subnet_name" {
  type = string
}

variable "subnet_address_prefixes" {
  type = list(string)
}

variable "nsg_name" {
  type = string
}

variable "ssh_source_address" {
  type = string
}

variable "nic_name" {
  type = string
}

variable "vm_name" {
  type = string
}

variable "vm_size" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "ssh_public_key" {
  type      = string
  sensitive = true
}

variable "os_disk_storage_account_type" {
  type    = string
  default = "Standard_LRS"
}

variable "disk_name" {
  type = string
}

variable "data_disk_storage_account_type" {
  type    = string
  default = "Standard_LRS"
}

variable "disk_size_gb" {
  type    = number
  default = 32
}

variable "tags" {
  type    = map(string)
  default = {}
}
