# Azure Sandbox IaC

Terraform project used to deploy Azure infrastructure through GitHub Actions.

## Resources deployed

- Resource Group
- Virtual Network
- Subnet
- Network Security Group
- Linux Virtual Machine
- Public IP Address

---

## Deployment Configuration

Before running the deployment, update:

```text
config/request.json
```

Example:

```json
{
  "resource_group_name": "rg-sandbox-dev",
  "location": "westeurope",

  "vnet_name": "vnet-sandbox",
  "vnet_address_space": "10.0.0.0/16",

  "subnet_name": "subnet-main",
  "subnet_prefix": "10.0.1.0/24",

  "vm_name": "linux-sandbox",
  "vm_size": "Standard_B2as_v2",

  "admin_username": "azureuser"
}
```

---

## Parameters

| Parameter | Description |
|------------|-------------|
| resource_group_name | Azure Resource Group name |
| location | Azure region |
| vnet_name | Virtual Network name |
| vnet_address_space | VNet CIDR range |
| subnet_name | Subnet name |
| subnet_prefix | Subnet CIDR range |
| vm_name | Virtual Machine name |
| vm_size | Azure VM SKU |
| admin_username | VM administrator username |

---

## How to Deploy

### 1. Update Configuration

Modify:

```text
config/request.json
```

with the required deployment values.

### 2. Commit Changes

```bash
git add .
git commit -m "New VM deployment request"
git push
```

### 3. Run GitHub Actions

Navigate to:

```text
GitHub → Actions → Terraform Workflow
```

and execute the workflow.

### 4. Review Terraform Plan

Verify that the planned resources match the requested configuration.

### 5. Apply Changes

Terraform will create the Azure resources defined in the configuration.

---

## Example Use Case

Example request:

- Resource Group: rg-app-dev
- VM Name: appvm01
- VM Size: Standard_B2as_v2
- Location: West Europe

Update `request.json`, commit the changes and run the workflow.

Terraform will provision the required Azure infrastructure automatically.
