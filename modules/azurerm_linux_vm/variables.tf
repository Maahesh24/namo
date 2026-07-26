variable "name" {
  type        = string
  description = "Linux VM name."
}

variable "location" {
  type        = string
  description = "Location for the Linux VM."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group for the Linux VM."
}

variable "size" {
  type        = string
  description = "Size of the Linux VM."
}

variable "admin_username" {
  type        = string
  description = "Admin username for the Linux VM."
}

variable "admin_ssh_public_key" {
  type        = string
  description = "SSH public key for the Linux VM."
}

variable "admin_password" {
  type        = string
  description = "Password for the Linux VM admin user."
  default     = null
}

variable "network_interface_id" {
  type        = string
  description = "ID of the network interface attached to the VM."
}

variable "tags" {
  type        = map(string)
  description = "Tags for the Linux VM."
  default     = {}
}
