variable "name" {
  type        = string
  description = "Key Vault secret name."
}

variable "value" {
  type        = string
  description = "Value to store in the Key Vault secret."
  sensitive   = true
}

variable "key_vault_id" {
  type        = string
  description = "Key Vault resource ID where the secret will be stored."
}

variable "content_type" {
  type        = string
  description = "Content type of the secret."
  default     = "text/plain"
}

variable "tags" {
  type        = map(string)
  description = "Tags for the Key Vault secret."
  default     = {}
}
