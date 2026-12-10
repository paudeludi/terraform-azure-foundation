variable "resource_group_name" {
  description = "Name of the Azure resource group."
  type        = string
}

variable "location" {
  description = "Azure deployment region."
  type        = string
}

variable "vnet_name_prefix" {
  description = "Naming prefix for virtual networks."
  type        = string
}

variable "subnet_name" {
  description = "Name of the subnet in each virtual network."
  type        = string
}

variable "vnet_count" {
  description = "Number of virtual networks to create."
  type        = number

  validation {
    condition = (
      var.vnet_count >= 0 &&
      var.vnet_count <= 256 &&
      floor(var.vnet_count) == var.vnet_count
    )

    error_message = "The VNet count must be a whole number between 0 and 256."
  }
}