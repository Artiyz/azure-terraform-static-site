# Changelog

## Assignment 4 – Final Release

### Added

- Production Terraform environment
- Separate production remote-state key
- Production Azure resource group
- Production Azure Storage static website
- Final production website validation evidence
- Final idempotency testing evidence

### Changed

- Updated website content from development release to production release
- Improved Storage account security settings
- Updated documentation for final submission

### Verified

- Production deployment completed successfully
- Remote state contains development and production state files
- Production website returned HTTP 200 over HTTPS
- JavaScript verification button worked
- Custom 404 page worked
- Final Terraform plan reported no changes

## Assignment 3 – Development Release

### Added

- Azure remote-state bootstrap configuration
- Reusable Terraform static website module
- Development environment configuration
- Azure Storage static website hosting
- HTML, CSS, JavaScript, SVG image, and custom 404 page
- Terraform validation, plan, deployment, and test evidence

### Fixed

- Disabled automatic Azure resource-provider registration after a 409 conflict
- Replaced deprecated blob arguments with storage_container_id
- Used temporary Storage account key authentication for Azure CLI blob verification

### Verified

- Eight Azure resources deployed successfully
- Remote Terraform state stored in Azure Blob Storage
- Website returned HTTP 200 over HTTPS
- Custom 404 page worked correctly
- Final Terraform plan reported no changes
