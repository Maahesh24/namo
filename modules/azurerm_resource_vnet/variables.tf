variable "name" {
  type        = string
  description = "Virtual network name."
}

variable "location" {
  type        = string
  description = "Virtual network location."
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group for the virtual network."
}

variable "address_space" {
  type        = list(string)
  description = "Address space for the virtual network."
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to the virtual network."
  default     = {}
}
