
#General Variables 
variable "customer_prefix" {
  description = "Prefix name for the customer or client"
  default     = "terra"
}

variable "location" {
  description = "Azure Region location for deployment of resources"
  type        = string
  default     = "eastus"
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "storage_account_skus" {
  description = "Map of environment to SKU"
  type        = map(string)
  default = {
    dev  = "Standard_LRS"
    qa   = "Standard_GRS"
    prod = "Standard_ZRS"
  }
}