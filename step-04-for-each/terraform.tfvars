resource_group_name = "rg-tf-step04-uks-001"
location            = "uksouth"
subnet_name         = "snet-application"

virtual_networks = {
  "vnet-tf-0" = {
    address_space = ["10.0.0.0/16"]
    subnet_prefix = ["10.0.1.0/24"]
  }

  "vnet-tf-1" = {
    address_space = ["10.1.0.0/16"]
    subnet_prefix = ["10.1.1.0/24"]
  }

  "vnet-tf-2" = {
    address_space = ["10.2.0.0/16"]
    subnet_prefix = ["10.2.1.0/24"]
  }
}