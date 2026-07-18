# Assignment 4 Final Test Checklist

| Test ID | Feature | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| F01 | Formatting | Terraform files pass formatting | Exit code 0 | Pass |
| F02 | Production validation | Configuration is valid | Validation successful | Pass |
| F03 | Production plan | 8 resources planned | 8 to add, 0 to change, 0 to destroy | Pass |
| F04 | Production apply | All resources deploy | 8 added, 0 changed, 0 destroyed | Pass |
| F05 | Remote state | Production state exists in Azure | production.terraform.tfstate found | Pass |
| F06 | Home page | Production site loads | HTTP 200 returned | Pass |
| F07 | JavaScript | Button updates status text | Success message displayed | Pass |
| F08 | Custom 404 | Invalid route shows error page | Custom 404 verified | Pass |
| F09 | Uploaded files | All website assets exist | Five files found | Pass |
| F10 | MIME types | Correct content types used | HTML, CSS, JS, SVG confirmed | Pass |
| F11 | Security | HTTPS-only and TLS 1.2 enabled | Confirmed in Azure query | Pass |
| F12 | Optimization | Public blob access disabled | Confirmed in Azure query | Pass |
| F13 | Idempotency | Second plan shows no changes | No changes reported | Pass |
| F14 | Version control | Descriptive commits pushed | Commit history available | Pass |
| F15 | Documentation | README and CHANGELOG updated | Final docs complete | Pass |
