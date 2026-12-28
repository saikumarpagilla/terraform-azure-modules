
variable "nsg_name" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "ssh_source_address" {
  description = "Public IP CIDR allowed to connect through SSH"
  type        = string
}

variable "tags" {
  type    = map(string)
  default = {}
}
