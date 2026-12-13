# Termination

Termination is deliberately separate from deployment. It is destructive and permanently deletes the website bucket after removing its contents.

- GitHub: dispatch `.github/workflows/terminate.yml` on `main` and enter exactly `pochinki-restaurant-109573999710-eu-west-3` in the confirmation input.
- PowerShell: set `S3_BUCKET` to that exact name and run `scripts/destroy.ps1 -ConfirmDestroy`.
- Bash: set `S3_BUCKET` and `DESTROY_CONFIRMATION` to that exact name and run `bash scripts/destroy.sh --confirm-destroy`.

The scripts abort in-progress multipart uploads, remove all object versions and delete markers (including in versioned buckets), remove the bucket website/policy/public-access-block configuration, delete the bucket, and verify it is gone. Only the exact Pochinki bucket is targeted. The GitHub OIDC role and shared account OIDC provider are retained. Never run the termination workflow to deploy or update the site.
