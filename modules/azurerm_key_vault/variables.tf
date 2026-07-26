variable "name" {
  type        = string
  description = "Key Vault name."
}

variable "location" {
  type        = string
  description = "Key Vault location."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group for the Key Vault."
}

variable "sku_name" {
  type        = string
  description = "SKU name for the Key Vault."
  default     = "standard"
}

variable "purge_protection_enabled" {
  type        = bool
  description = "Set purge protection on the Key Vault."
  default     = false
}

variable "enabled_for_disk_encryption" {
  type        = bool
  description = "Enable Key Vault for disk encryption."
  default     = false
}

variable "enabled_for_deployment" {
  type        = bool
  description = "Enable Key Vault for deployment."
  default     = true
}

variable "enabled_for_template_deployment" {
  type        = bool
  description = "Enable Key Vault for template deployment."
  default     = true
}

variable "tags" {
  type        = map(string)
  description = "Tags for the Key Vault."
  default     = {}
}
