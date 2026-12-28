
variable "disk_name" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "storage_account_type" {
  type    = string
  default = "Standard_LRS"
}

variable "disk_size_gb" {
  type    = number
  default = 32
}

variable "virtual_machine_id" {
  type = string
}

variable "lun" {
  type    = number
  default = 0
}

variable "caching" {
  type    = string
  default = "ReadWrite"
}

variable "tags" {
  type    = map(string)
  default = {}
}
