variable "name" {
  type        = string
  description = "Subnet name."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group for the subnet."
}

variable "vnet_name" {
  type        = string
  description = "Virtual network name for the subnet."
}

variable "address_prefix" {
  type        = string
  description = "Address prefix for the subnet."
}

variable "tags" {
  type        = map(string)
  description = "Tags for the subnet."
  default     = {}
}
