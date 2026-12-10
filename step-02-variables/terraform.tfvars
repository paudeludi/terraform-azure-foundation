resource_group_name     = "rg-tf-step02-uks-001"
location                = "uksouth"
vnet_name               = "vnet-tf-step02-001"
vnet_address_space      = ["10.0.0.0/16"]
subnet_name             = "snet-application"
subnet_address_prefixes = ["10.0.1.0/24"]