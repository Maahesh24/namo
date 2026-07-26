variable "resource_group_name" {
  type        = string
  description = "Name of the Azure resource group."
}

variable "location" {
  type        = string
  description = "Azure region for the resources."
}

variable "vnet_name" {
  type        = string
  description = "Name of the Azure virtual network."
}

variable "address_space" {
  type        = list(string)
  description = "Address space for the virtual network."
}

variable "subnet_name" {
  type        = string
  description = "Name of the subnet."
}

variable "subnet_address_prefix" {
  type        = string
  description = "Address prefix for the subnet."
}

variable "bastion_subnet_name" {
  type        = string
  description = "Name of the Azure Bastion subnet."
}

variable "bastion_subnet_address_prefix" {
  type        = string
  description = "Address prefix for the Azure Bastion subnet."
}

variable "bastion_public_ip_name" {
  type        = string
  description = "Name for the Azure Bastion public IP."
}

variable "bastion_name" {
  type        = string
  description = "Name of the Azure Bastion host."
}

variable "public_ip_name" {
  type        = string
  description = "Name for the public IP used by the VM."
}

variable "nic_name" {
  type        = string
  description = "Name for the network interface."
}

variable "vm_name" {
  type        = string
  description = "Name of the Linux virtual machine."
}

variable "vm_size" {
  type        = string
  description = "Size of the Linux virtual machine."
}

variable "admin_username" {
  type        = string
  description = "Admin username for the Linux VM."
}

variable "admin_ssh_public_key" {
  type        = string
  description = "SSH public key for the Linux VM."
}

variable "key_vault_name" {
  type        = string
  description = "Name of the Azure Key Vault."
}

variable "key_vault_sku" {
  type        = string
  description = "SKU for the Azure Key Vault."
  default     = "standard"
}

variable "key_vault_purge_protection_enabled" {
  type        = bool
  description = "Enable purge protection for the Key Vault."
  default     = false
}

variable "key_vault_enabled_for_disk_encryption" {
  type        = bool
  description = "Allow the Key Vault to be used for disk encryption."
  default     = false
}

variable "key_vault_enabled_for_deployment" {
  type        = bool
  description = "Allow the Key Vault to be used for deployment."
  default     = true
}

variable "key_vault_enabled_for_template_deployment" {
  type        = bool
  description = "Allow the Key Vault to be used for template deployments."
  default     = true
}

variable "vm_password_secret_name" {
  type        = string
  description = "Secret name for the VM admin password."
}

variable "vm_password_secret_value" {
  type        = string
  description = "Secret value for the VM admin password."
  sensitive   = true
}

variable "tags" {
  type        = map(string)
  description = "Tags applied to all resources."
  default = {
    environment = "dev"
    project     = "example"
  }
}
