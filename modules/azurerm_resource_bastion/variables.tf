variable "name" {
  type        = string
  description = "Name of the Azure Bastion host."
}

variable "location" {
  type        = string
  description = "Location for the Azure Bastion host."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group for the Azure Bastion host."
}

variable "bastion_subnet_id" {
  type        = string
  description = "Subnet ID for the Azure Bastion host."
}

variable "public_ip_name" {
  type        = string
  description = "Public IP name for the Azure Bastion host."
}

variable "tags" {
  type        = map(string)
  description = "Tags applied to the Azure Bastion resources."
  default     = {}
}
