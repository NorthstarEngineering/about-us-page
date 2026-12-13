# Pochinki Burger — Aswan

Responsive static website built from the supplied Stitch HTML pages and hosted on Amazon S3 website hosting in `eu-west-3`. GitHub Actions builds/deploys the static files from `main` using the existing GitHub OIDC provider and a project-scoped IAM role.

## Imagery

The user supplied the Pochinki logo, team group, and branch storefront photographs. They are optimized WebP files in `assets/brand`, `assets/team`, and `assets/restaurant/storefront`. Seven menu-item photos and the fries photo are compressed Pexels stock images selected to resemble the menu descriptions. They are explicitly labeled illustrative, not actual Pochinki meals. Pexels source URLs and dimensions are recorded in `asset-manifest.csv` and `asset-manifest.json`. The original Aswan menu artwork is retained at `assets/reference/pochinki-menu-original.jpeg`.

## Workflow files

- `.github/workflows/deploy.yml` builds (no framework/build tool is required) and deploys pages, optimized images, and the manifest to S3, then checks every page and image endpoint.
- `.github/workflows/terminate.yml` is manual only. It requires the exact project bucket name and deletes only that project bucket, versions, delete markers, and incomplete uploads. It preserves the IAM role/shared OIDC provider.

Repository variables: `AWS_ROLE_ARN`, `AWS_REGION=eu-west-3`, `S3_BUCKET=pochinki-restaurant-109573999710-eu-west-3`.

Live URL: http://pochinki-restaurant-109573999710-eu-west-3.s3-website.eu-west-3.amazonaws.com/

## Local deployment / termination

For deploy, set AWS authentication, `AWS_REGION`, and `S3_BUCKET`; use `scripts/deploy.ps1` or `bash scripts/deploy.sh`.

For local teardown, set `S3_BUCKET` and run `scripts/destroy.ps1 -ConfirmDestroy`. The Bash script also requires `DESTROY_CONFIRMATION` to match the exact bucket name. Teardown is independent of deployment.

See `docs/ARCHITECTURE.md`, `docs/DEPLOYMENT.md`, `docs/TERMINATION.md`, `docs/OPERATIONS.md`, `docs/EXECUTION_REPORT.md`, and `PHOTO_RESEARCH_REPORT.md`.
