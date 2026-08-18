# Azure Production Terraform

A modular Infrastructure as Code project demonstrating how a production-oriented Azure environment can be designed and validated using **Terraform**.

The project focuses on reusable Terraform modules, security, monitoring, application hosting, and automated CI validation with GitHub Actions.

> **Note:** This is a portfolio project. The Terraform configuration is built and validated locally and through CI, but the infrastructure is not deployed to Azure because no Azure subscription is used.

## Architecture

```mermaid
flowchart TB
    GH[GitHub Repository] --> CI[GitHub Actions]
    CI --> TF[Terraform Validation]

    TF --> RG[Azure Resource Group]

    RG --> NET[Networking Module]
    RG --> SEC[Security Module]
    RG --> APP[Application Module]
    RG --> MON[Monitoring Module]

    NET --> VNET[Virtual Network]
    VNET --> SUBNET[Subnets]
    SUBNET --> NSG[Network Security Group]

    SEC --> KV[Azure Key Vault]
    SEC --> MI[Managed Identity]
    SEC --> RBAC[Azure RBAC]

    APP --> PLAN[App Service Plan]
    PLAN --> WEB[Linux Web App]

    MI --> WEB

    MON --> LAW[Log Analytics Workspace]
    MON --> AI[Application Insights]
    WEB --> DIAG[Diagnostic Settings]
    DIAG --> LAW
    AI --> LAW
```

## Project Structure

```text
azure-production-terraform/
├── .github/
│   └── workflows/
│       └── terraform.yml
│
├── environments/
│   └── dev/
│       ├── locals.tf
│       ├── main.tf
│       ├── outputs.tf
│       └── variables.tf
│
├── modules/
│   ├── networking/
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   └── variables.tf
│   │
│   ├── security/
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   └── variables.tf
│   │
│   ├── app/
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   └── variables.tf
│   │
│   └── monitoring/
│       ├── main.tf
│       ├── outputs.tf
│       └── variables.tf
│
└── README.md
```

## Terraform Modules

### Networking

The networking module provides the base network infrastructure:

* Azure Virtual Network
* Subnets
* Network Security Group
* Security rules and subnet associations

### Security

The security module provides identity and secrets-management resources:

* Azure Key Vault
* User Assigned Managed Identity
* Azure RBAC role assignments
* Secure identity-based access without embedding credentials in application infrastructure

### Application

The application module provides the application hosting layer:

* Azure App Service Plan
* Linux Web App
* HTTPS-only configuration
* User Assigned Managed Identity integration
* Configurable App Service SKU

The Managed Identity created by the security module is passed to the application module through Terraform module outputs.

### Monitoring

The monitoring module provides observability resources:

* Log Analytics Workspace
* Application Insights
* Azure Monitor Diagnostic Settings
* Web App logs and metrics integration

## Module Dependencies

```text
Networking

Security
   │
   └── Managed Identity
            │
            ▼
       Application
            │
            └── Linux Web App
                    │
                    ▼
               Monitoring
```

Terraform references between module outputs and inputs create the required resource dependencies automatically.

## CI/CD

The repository includes a GitHub Actions workflow that automatically validates the Terraform configuration on pushes and pull requests.

The CI pipeline performs:

```text
Checkout repository
        │
        ▼
Setup Terraform
        │
        ▼
terraform fmt -check
        │
        ▼
terraform init -backend=false
        │
        ▼
terraform validate
```

The workflow intentionally does **not** execute `terraform apply`.

No Azure credentials or subscription are required for the CI validation workflow.

## Local Validation

From the development environment:

```bash
cd environments/dev
terraform init
terraform validate
```

To format the entire repository:

```bash
terraform fmt -recursive
```

A successful validation produces:

```text
Success! The configuration is valid.
```

## Design Principles

This project demonstrates several Infrastructure as Code practices:

* Modular Terraform architecture
* Separation of environment configuration and reusable modules
* Consistent resource naming and tagging
* Managed Identity instead of embedded application credentials
* Azure RBAC
* Centralized monitoring
* Terraform outputs for cross-module dependencies
* Automated Terraform formatting and validation
* Git-based infrastructure change tracking

## Technologies

* Microsoft Azure
* Terraform
* AzureRM Provider
* Azure Virtual Network
* Azure Network Security Groups
* Azure Key Vault
* Azure Managed Identities
* Azure RBAC
* Azure App Service
* Azure Monitor
* Log Analytics
* Application Insights
* GitHub Actions
* Git

## Deployment Status

**Infrastructure deployment is intentionally not performed.**

The purpose of this repository is to demonstrate Azure infrastructure design and Terraform engineering practices without requiring an active Azure subscription.

The configuration has been:

* formatted with `terraform fmt`
* initialized with `terraform init`
* validated with `terraform validate`
* integrated with GitHub Actions for continuous validation

## Future Improvements

Potential extensions include:

* Remote Terraform state using Azure Storage
* Multiple environments such as staging and production
* Private Endpoints
* Azure Front Door or Application Gateway
* Web Application Firewall
* Deployment slots
* Automated security scanning
* Terraform plan generation in CI when Azure credentials are available
