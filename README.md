# Automated Azure Static Website Deployment Using Terraform

## Project Overview

This project uses Terraform to deploy a static website to Microsoft Azure.

The Assignment 3 implementation includes:

- Azure remote Terraform state
- Reusable Terraform module
- Development resource group
- Azure Storage static website hosting
- HTML, CSS, JavaScript, SVG image, and custom 404 page
- Terraform validation and testing
- GitHub version control

## Project Structure

- `bootstrap/` — Creates the Azure resources used for remote Terraform state.
- `modules/static-site/` — Contains the reusable Terraform module.
- `environments/dev/` — Contains the development environment configuration.
- `website/` — Contains the website files.
- `evidence/test-results/` — Contains validation, deployment, and testing evidence.

## Prerequisites

Install:

- Terraform
- Azure CLI
- Git

Sign in to Azure:

```bash
az login
```

Set the Azure subscription:

```bash
az account set --subscription "YOUR_SUBSCRIPTION_ID"
export ARM_SUBSCRIPTION_ID="$(az account show --query id -o tsv)"
```

## Deploy the Remote-State Resources

```bash
cd bootstrap

terraform init

terraform validate

terraform plan \
  -var="subscription_id=$ARM_SUBSCRIPTION_ID" \
  -var="storage_account_name=YOUR_UNIQUE_STATE_STORAGE_NAME" \
  -out=bootstrap.tfplan

terraform apply bootstrap.tfplan
```

## Deploy the Development Website

```bash
cd ../environments/dev

export ARM_ACCESS_KEY="$(
  az storage account keys list \
    --resource-group rg-cst8922-tfstate \
    --account-name YOUR_STATE_STORAGE_NAME \
    --query "[0].value" \
    --output tsv
)"

terraform init -reconfigure

terraform validate

terraform plan \
  -var="subscription_id=$ARM_SUBSCRIPTION_ID" \
  -var-file="dev.tfvars" \
  -out=dev.tfplan

terraform apply dev.tfplan

terraform output development_website_url
```

## Testing

Run the formatting check:

```bash
terraform fmt -check -recursive ../..
```

Validate the configuration:

```bash
terraform validate
```

List the deployed resources:

```bash
terraform state list
```

Confirm that no changes are required:

```bash
terraform plan \
  -var="subscription_id=$ARM_SUBSCRIPTION_ID" \
  -var-file="dev.tfvars"
```

Expected result:

```text
No changes. Your infrastructure matches the configuration.
```

Test the website by:

- Opening the Terraform website URL
- Selecting **Verify deployment**
- Opening an invalid URL to test the custom 404 page

## Cleanup

Do not destroy the resources before the presentation.

After the assignment is complete:

```bash
terraform plan \
  -destroy \
  -var="subscription_id=$ARM_SUBSCRIPTION_ID" \
  -var-file="dev.tfvars" \
  -out=dev-destroy.tfplan

terraform apply dev-destroy.tfplan
```

## Security

The repository does not include:

- Terraform state files
- Saved Terraform plan files
- Azure access keys
- `.env.local`
- `.terraform` folders

## Team Members

- Artin Kaveh
- Varus Emegni Limogne
- Aderemilekun Olanrewaju

## Repository

GitHub repository:

https://github.com/Artiyz/azure-terraform-static-site

Commit history:

https://github.com/Artiyz/azure-terraform-static-site/commits/main