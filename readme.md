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

Terraform proposes destroying the highest-indexed instance and its corresponding subnet.

## 4. Resource Provisioning with `for_each`

### Q1. What type of value does `for_each` accept?

**B - A map or a set of strings.**

Creates independently identifiable resource instances using collection keys.

### Q2. What is the main difference between `count` and `for_each`?

**B - Index-based versus key-based resource identity.**

| Feature | `count` | `for_each` |
|---|---|---|
| Input | Integer | Map or string set |
| Identity | Index | Key |
| Address | `vnet[0]` | `vnet["network-a"]` |
| Best suited for | Interchangeable resources | Named resources |
| Middle-entry removal | May shift list-based configurations | Preserves remaining identities |

### Q3. Which expression gives the current item's value?

**C - `each.value`**

Accesses the current collection value, while `each.key` identifies the instance.

```hcl
name          = each.key
address_space = each.value.address_space
```

### Q4. When is `count` the better choice?

**B - Turning a single resource on or off.**

Suitable for conditional provisioning and interchangeable resource instances.

```hcl
count = var.enabled ? 1 : 0
```

## 5. Data Sources

### Q1. Which block reads an existing resource without managing it?

**C - `data`**

Retrieves existing infrastructure attributes without taking lifecycle ownership.

```hcl
data "azurerm_resource_group" "existing" {
  name = var.resource_group_name
}
```

### Q2. How do you reference the location of a data source named `existing`?

**B - `data.azurerm_resource_group.existing.location`**

Retrieves the existing resource group's location dynamically.

### Q3. What happens to the existing resource group during `terraform destroy`?

**B - It remains unchanged.**

Terraform destroys managed resources but retains infrastructure referenced through data sources.

### Q4. What happens if the referenced resource group does not exist?

**B - The plan fails with a resource-not-found error.**

Data sources require existing, accessible infrastructure and do not create missing resources.

### Q5. Which is a good use of a data source?

**B - Consuming shared infrastructure owned by another team.**

Examples include existing resource groups, virtual networks and centrally managed Key Vaults.

## 6. Troubleshooting

### Invalid Index - Set Collection

**Issue:** AzureRM exposes `address_space` as a set, which does not support numerical indexing.

Incorrect:

```hcl
azurerm_virtual_network.vnet[count.index].address_space[0]
```

Correct:

```hcl
one(azurerm_virtual_network.vnet[count.index].address_space)
```

The `one()` function retrieves the single expected address space without relying on collection ordering.

## 7. Operational Best Practices

- Use explicit variable types and descriptions.
- Prefer implicit resource dependencies.
- Use `for_each` for independently named resources.
- Keep credentials and state files out of Git.
- Commit provider dependency lock files.
- Review execution plans before applying changes.
- Use secured remote state for collaborative environments.

![alt text](image.png)

### Standard Execution Workflow

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

Terraform | HCL | AzureRM | Azure CLI | Microsoft Azure