variable "resource_group_name" {
  description = "Name of the existing Azure resource group."
  type        = string
}

variable "storage_account_name" {
  description = "Globally unique Azure storage account name."
  type        = string

  validation {
    condition = can(
      regex("^[a-z0-9]{3,24}$", var.storage_account_name)
    )

    error_message = "Storage account names must contain 3 to 24 lowercase letters and numbers."
  }
}

variable "vnet_name" {
  description = "Name of the virtual network."
  type        = string
}

variable "vnet_address_space" {
  description = "Address spaces assigned to the virtual network."
  type        = list(string)
}