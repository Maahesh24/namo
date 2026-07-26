variable "name" {
  type        = string
  description = "Network interface name."
}

variable "location" {
  type        = string
  description = "Location for the network interface."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group for the network interface."
}

variable "subnet_id" {
  type        = string
  description = "Subnet ID for the network interface."
}

variable "public_ip_id" {
  type        = string
  description = "Public IP resource ID for the network interface."
}

variable "tags" {
  type        = map(string)
  description = "Tags for the network interface."
  default     = {}
}
