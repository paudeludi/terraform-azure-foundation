variable "resource_group_name" {
  description = "Name of the Azure resource group."
  type        = string
}

variable "location" {
  description = "Azure deployment region."
  type        = string
}

variable "subnet_name" {
  description = "Name of the subnet in each virtual network."
  type        = string
}

variable "virtual_networks" {
  description = "Virtual networks and their corresponding address ranges."

  type = map(object({
    address_space = list(string)
    subnet_prefix = list(string)
  }))
}