# Azure Terraform DevSecOps Project

This repository contains a production-ready Terraform configuration for Azure infrastructure using reusable child modules, Key Vault secret integration, and CI/CD security scanning.

## What is included

- Azure Resource Group, VNet, Subnets, Public IP, NIC, Bastion, Linux VM
- Azure Key Vault + VM credential secret storage
- `for_each` subnet creation
- Root module variables and environment support
- GitHub Actions CI/CD workflow
- Security scanning with `terraform fmt`, `validate`, `TFLint`, `tfsec`, `Checkov`, `TruffleHog`, and `Gitleaks`
- Remote backend template support
- Repository hygiene with `.gitignore`

## Recommended commands

```bash
terraform fmt -recursive
terraform init -backend=false
terraform validate
terraform plan
```

## Environment separation

Create environment-specific variable files and pass them at runtime:

```bash
terraform plan -var-file=environments/dev.tfvars
terraform apply -var-file=environments/dev.tfvars
```

## Remote backend

This repo includes `backend.tf` as a template for Azure remote state. Configure Azure storage backend values and uncomment the block when your backend storage account and container exist.

## GitHub Actions

The workflow is configured at `.github/workflows/terraform-ci.yml` and includes:

- Stage 1: Security scan and Terraform validation
- Stage 2: Terraform plan
- Stage 3: Manual approval via GitHub environment `production`
- Stage 4: Terraform apply on `main`

## Notes

- Do not commit sensitive `.tfvars` files containing secrets.
- Use `*.tfvars.example` or `environments/*.tfvars.example` for safe examples.
