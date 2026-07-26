variable "name" {
  type        = string
  description = "Public IP name."
}

variable "location" {
  type        = string
  description = "Location for the public IP."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group containing the public IP."
}

variable "allocation_method" {
  type        = string
  description = "IP allocation method."
}

variable "sku" {
  type        = string
  description = "SKU for the public IP."
}

variable "tags" {
  type        = map(string)
  description = "Tags for the public IP."
  default     = {}
}
