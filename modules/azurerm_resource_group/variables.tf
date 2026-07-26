variable "name" {
  type        = string
  description = "Resource group name."
}

variable "location" {
  type        = string
  description = "Resource group location."
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to the resource group."
  default     = {}
}
