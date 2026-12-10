# Terraform - Azure Infrastructure Foundation

## 1. Resource Provisioning

### Q1. Which block type did you use to create the resource group?

**B - `resource`**

Defines infrastructure that Terraform creates, updates and manages throughout its lifecycle.

### Q2. How does Terraform know to create the resource group before the virtual network?

**C - Resource reference creates a dependency.**

Terraform automatically establishes implicit dependencies through resource references and determines the execution order.

```hcl
resource_group_name = azurerm_resource_group.main.name
```

### Q3. What does the `terraform.tfstate` file store?

**B - The link between Terraform configuration and actual Azure resources.**

State maintains resource mappings, attributes, IDs and dependency metadata. It should be stored securely and excluded from Git.

## 2. Variables and Outputs

### Q1. Which block declares an input variable?

**A - `variable`**

Declares configurable inputs, separating infrastructure logic from environment-specific values.

```hcl
variable "location" {
  type = string
}
```

### Q2. What is the main purpose of an output block?

**B - Display values after apply or expose them to other configurations.**

Outputs expose infrastructure attributes for reuse across modules, configurations and deployment pipelines.

```hcl
output "virtual_network_id" {
  value = azurerm_virtual_network.vnet.id
}
```

## 3. Resource Provisioning with `count`

### Q1. What type of value does `count` accept?

**A - A whole number.**

Accepts a non-negative integer representing the number of resource instances.

```hcl
count = var.vnet_count
```

### Q2. Which expression gives the current item's position?

**B - `count.index`**

Returns the zero-based index of the current resource instance.

```hcl
name = "vnet-tf-${count.index}"
```

### Q3. With `count = 3`, what is the address of the second virtual network?

**B - `vnet[1]`**

Terraform uses zero-based indexing.

```hcl
azurerm_virtual_network.vnet[1]
```

### Q4. When count changes from 3 to 2, which virtual network is removed?

**C - The last one, index 2.**

Terraform proposes destroying the highest-indexed instance