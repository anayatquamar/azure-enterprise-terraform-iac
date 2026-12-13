# Azure Enterprise Terraform Infrastructure Engineering

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-1.9+-7B42BC?style=for-the-badge&logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Azure-Cloud%20IaC-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Policy--as--Code-OPA%20%26%20Checkov-10B981?style=for-the-badge" />
  <img src="https://img.shields.io/badge/FinOps-Infracost-F59E0B?style=for-the-badge" />
</p>

Enterprise-grade **Terraform Implementation for Azure Cloud Infrastructure** with modular architecture (`modules/`, `environments/dev|uat|prod`, `global/`), remote state locking on Azure Storage, Workload Identity Federation (OIDC), lifecycle guardrails, drift detection, `tflint`/`checkov`/`tfsec` scanning, and Infracost estimation.

## Architecture & Lifecycle Flow

```mermaid
flowchart LR
    Dev["Terraform Code (Modules + Envs)"] --> Lint["TFLint / Checkov / tfsec"]
    Lint --> Cost["Infracost Estimation"]
    Cost --> Plan["Terraform Plan (OIDC Auth)"]
    Plan --> State["Azure Storage Remote State + Blob Lock"]
    State --> Drift["Scheduled Drift Detection"]
```

## Repository Structure

```text
azure-enterprise-terraform-iac/
├── global/
│   └── backend.tf                  # Azure Storage remote backend with OIDC
├── modules/
│   ├── networking/                 # VNet, Subnets, NSG, Azure Firewall
│   └── compute-aks/                # AKS, Key Vault, Storage Account
├── environments/
│   ├── dev/terraform.tfvars.example
│   ├── uat/terraform.tfvars.example
│   └── prod/terraform.tfvars.example
├── scripts/
│   └── drift-detection.ps1         # Automated terraform plan -detailed-exitcode
├── .gitignore
└── README.md
```

## Quick Start

```bash
cp environments/prod/terraform.tfvars.example environments/prod/terraform.tfvars
terraform init
terraform validate
terraform plan -var-file="environments/prod/terraform.tfvars" -out=tfplan
```
