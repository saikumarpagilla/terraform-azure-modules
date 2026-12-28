
variable "vm_name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "vm_size" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "ssh_public_key" {
  description = "Public SSH key content"
  type        = string
  sensitive   = true
}

variable "nic_id" {
  type = string
}

variable "os_disk_storage_account_type" {
  type    = string
  default = "Standard_LRS"
}

variable "tags" {
  type    = map(string)
  default = {}
}
