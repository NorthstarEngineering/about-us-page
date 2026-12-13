# Pochinki Restaurant

Responsive static site based on the supplied Google Stitch HTML pages. Four separate pages are hosted on Amazon S3 website hosting in `eu-west-3`; GitHub Actions deploys from `main` through repository-scoped AWS OIDC.

## Authentic imagery
`assets/brand/pochinki-logo.jpeg` and `assets/reference/pochinki-menu-original.jpeg` were downloaded from the user-provided MenuEgypt URLs. The seven `assets/products/burgers/*.jpg` files are authentic crops of the labeled burger photos in the original menu artwork. They are necessarily low resolution; higher-resolution originals were not located. No stock or generated imagery is used. Staff, store, fries, sauces, and sides photos are not available in verified sources and are omitted/marked missing. See `PHOTO_RESEARCH_REPORT.md`, `asset-manifest.csv`, and `asset-manifest.json`. `POCHINKI_AUTHENTIC_ASSETS.zip` contains the collected originals and crops.

## Deploy
Push to `main` or dispatch **Deploy static site**. Repository variables: `AWS_ROLE_ARN`, `AWS_REGION=eu-west-3`, `S3_BUCKET=pochinki-restaurant-109573999710-eu-west-3`. The action checks all page files and public image URLs.

Local deployment: set AWS credentials, `AWS_REGION`, and `S3_BUCKET`; run `scripts/deploy.ps1` or `bash scripts/deploy.sh`.

Live site: http://pochinki-restaurant-109573999710-eu-west-3.s3-website.eu-west-3.amazonaws.com/

## Termination
The separate **Terminate Pochinki website** workflow is manual only and requires typing the exact bucket name. Or, locally set `S3_BUCKET` and run `scripts/destroy.ps1 -ConfirmDestroy`; the shell version requires `DESTROY_CONFIRMATION` to equal the exact bucket name. Teardown deletes only the exact project bucket, its object versions/delete markers, incomplete multipart uploads, and bucket website/public-read configuration. It retains the project OIDC IAM role and the account's shared GitHub OIDC provider.
