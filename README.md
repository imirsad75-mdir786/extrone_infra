# xtrone — Azure Terraform Infrastructure

Reusable Terraform infrastructure for provisioning Azure networking and Linux virtual machine environments (`dev`, `qa`, and `prod`) using modular HCL configurations.

## Project Structure

```text
extron-ui/
├── environments/
│   ├── dev_environment/
│   │   ├── main.tf
│   │   ├── provider.tf
│   │   ├── terraform.tfvars
│   │   └── variable.tf
│   ├── qa_environment/
│   │   ├── main.tf
│   │   ├── provider.tf
│   │   ├── terraform.tfvars
│   │   └── variable.tf
│   └── prod_environment/
│       ├── main.tf
│       ├── provider.tf
│       ├── terraform.tfvars
│       └── variable.tf
└── modules/
    ├── azurerm_resource group/
    ├── azurerm_virtual network/
    ├── azurerm_subnet/
    ├── azurerm_public_ip/
    ├── azurerm_network_security_group/
    ├── azurerm_network_interface/
    └── azurerm_virtual machine/
```

Every module follows the same minimal pattern with `main.tf` and `variable.tf` (`for_each = var.<name>` and `type = any`).

## Infrastructure Architecture

```mermaid
flowchart LR
    RG["Resource Group"] --> VNet["Virtual Network"]
    RG --> PIP["Public IP (Static, Standard)"]
    RG --> NSG["Network Security Group (SSH 22)"]
    VNet --> Subnet["Subnet"]
    Subnet --> NIC["Network Interface"]
    PIP --> NIC
    NSG --> NIC
    NIC --> VM["Linux Virtual Machine (Ubuntu 22.04 LTS)"]
```

## Modules

| Module Folder | Azure Resource(s) | Notes |
| --- | --- | --- |
| `azurerm_resource group` | `azurerm_resource_group` | Creates resource groups from `var.resource_group` |
| `azurerm_virtual network` | `azurerm_virtual_network` | Creates VNets with configurable `address_space` |
| `azurerm_subnet` | `azurerm_subnet` | Creates subnets inside the target VNet |
| `azurerm_public_ip` | `azurerm_public_ip` | Creates Static Standard public IPs |
| `azurerm_network_security_group` | `azurerm_network_security_group` | Creates NSGs with a configurable `security_rule` |
| `azurerm_network_interface` | `azurerm_network_interface`, `azurerm_network_interface_security_group_association` | Uses `data` blocks to look up subnet, public IP, and NSG, then associates the NSG |
| `azurerm_virtual machine` | `azurerm_linux_virtual_machine` | Uses a `data` block to look up the NIC and deploys Ubuntu 22.04 LTS |

## Environments

All environments are deployed in **Central India** using `hashicorp/azurerm` (`5.16.0`).

| Environment | Resource Prefix | VNet CIDR | Subnet CIDR | VM Size | NSG Rule |
| --- | --- | --- | --- | --- | --- |
| **dev** | `*-extron-dev` | `10.0.0.0/16` | `10.0.1.0/24` | `Standard_B1s` | Allow-SSH (TCP 22) |
| **qa** | `*-extron-qa` | `10.1.0.0/16` | `10.1.1.0/24` | `Standard_B1s` | Allow-SSH (TCP 22) |
| **prod** | `*-extron-prod` | `10.2.0.0/16` | `10.2.1.0/24` | `Standard_B2s` | Allow-SSH (TCP 22) |

Each environment creates:
- Resource Group (`rg-extron-<env>`)
- Virtual Network (`vnet-extron-<env>`)
- Subnet (`snet-extron-<env>`)
- Public IP (`pip-extron-<env>`)
- Network Security Group (`nsg-extron-<env>`)
- Network Interface (`nic-extron-<env>`) with NSG attached
- Linux Virtual Machine (`vm-extron-<env>`, `Canonical` / `0001-com-ubuntu-server-jammy` / `22_04-lts`)

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) `>= 1.5.0`
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) authenticated to your Azure subscription (`az login`)
- Subscription ID configured via `ARM_SUBSCRIPTION_ID` environment variable or added inside `provider "azurerm"` in `provider.tf`

## Getting Started

1. Update the placeholder `admin_password` in the target environment's `terraform.tfvars` (do not commit real passwords to Git).
2. Move into the environment folder you want to deploy:

```bash
cd environments/dev_environment
```

3. Initialize, validate, plan, and apply:

```bash
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan
terraform apply
```

4. To remove the deployed resources:

```bash
terraform destroy
```

Replace `dev_environment` with `qa_environment` or `prod_environment` for the other environments.

## Security Notes

- **Passwords:** Replace `CHANGE_ME_P@ssw0rd123!` in each `terraform.tfvars` before applying, and avoid committing real credentials to version control. For production, prefer SSH key authentication.
- **NSG Rules:** `Allow-SSH` currently allows `source_address_prefix = "*"` for lab/assignment convenience. Restrict it to your trusted IP range before using in a shared or production environment.
