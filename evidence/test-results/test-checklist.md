# Assignment 3 Development Test Results

| Test ID | Feature | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| T01 | Terraform formatting | Terraform files pass formatting | Exit code 0 | Pass |
| T02 | Terraform validation | Configuration validates without warnings | Configuration valid | Pass |
| T03 | Remote backend | AzureRM backend initializes successfully | Backend initialized | Pass |
| T04 | Terraform plan | Eight resources are planned | 8 added, 0 changed, 0 destroyed | Pass |
| T05 | Terraform deployment | All resources deploy successfully | 8 resources created | Pass |
| T06 | Remote state | Terraform state exists in Azure Blob Storage | development.terraform.tfstate found | Pass |
| T07 | Home page | Website returns HTTP 200 | HTTP 200 received | Pass |
| T08 | HTML content | Project title and team information appear | Content displayed | Pass |
| T09 | CSS | Website styling loads | Styled page displayed | Pass |
| T10 | SVG image | Cloud image loads | Image displayed | Pass |
| T11 | JavaScript | Button changes deployment status | Success message displayed | Pass |
| T12 | Custom 404 | Invalid path shows the custom error page | Custom page displayed with HTTP 404 | Pass |
| T13 | HTTPS | Website endpoint uses HTTPS | HTTPS endpoint confirmed | Pass |
| T14 | Uploaded files | Five website files exist in the $web container | All five files found | Pass |
| T15 | MIME types | Correct content types are assigned | HTML, CSS, JavaScript and SVG confirmed | Pass |
| T16 | Storage security | HTTPS-only and TLS 1.2 are enabled | Settings confirmed | Pass |
| T17 | Resource tags | Project and environment tags are present | Tags confirmed | Pass |
| T18 | Idempotency | A second Terraform plan reports no changes | No changes reported | Pass |

## Challenges and Solutions

### Azure resource-provider registration conflict

The initial bootstrap plan failed when the AzureRM provider attempted to register multiple unrelated Azure resource providers simultaneously. Azure returned a 409 conflicting concurrent write error.

The provider configuration was updated to disable automatic registration:

```hcl
resource_provider_registrations = "none"
Only Microsoft.Resources and Microsoft.Storage were registered manually. Terraform validation, planning and deployment then completed successfully.

Deprecated Storage blob arguments

Initial validation reported that storage_account_name and storage_container_name were deprecated for azurerm_storage_blob.

The module was updated to use storage_container_id. Validation then completed without warnings, and the corrected plan deployed successfully.

Azure CLI blob authorization

The first website blob-list command used Azure identity authentication and failed because the account did not have a Storage Blob data-plane role.

For verification, the command was rerun using the development Storage account key stored temporarily in an environment variable. The key was not printed, stored in source files or committed to Git.
