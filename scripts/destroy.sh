#!/usr/bin/env bash
set -euo pipefail
EXPECTED_BUCKET='pochinki-restaurant-109573999710-eu-west-3'
BUCKET="${S3_BUCKET:-}"
[[ "$BUCKET" == "$EXPECTED_BUCKET" ]] || { echo "Refusing unexpected bucket: $BUCKET" >&2; exit 2; }
[[ "${DESTROY_CONFIRMATION:-}" == "$EXPECTED_BUCKET" ]] || { echo "Set DESTROY_CONFIRMATION to the exact bucket name to confirm deletion." >&2; exit 2; }
aws sts get-caller-identity >/dev/null
# Abort incomplete multipart uploads first.
while IFS=$'\t' read -r key upload_id; do
  [[ -n "$upload_id" ]] && aws s3api abort-multipart-upload --bucket "$BUCKET" --key "$key" --upload-id "$upload_id"
done < <(aws s3api list-multipart-uploads --bucket "$BUCKET" --output json | jq -r '.Uploads[]? | [.Key,.UploadId] | @tsv')
# Delete all object versions and delete markers. This also handles versioned buckets.
while IFS= read -r encoded; do
  [[ -z "$encoded" ]] && continue
  key=$(jq -r '.[0]' <<<"$encoded"); version=$(jq -r '.[1]' <<<"$encoded")
  aws s3api delete-object --bucket "$BUCKET" --key "$key" --version-id "$version" >/dev/null
done < <(aws s3api list-object-versions --bucket "$BUCKET" --output json | jq -c '(.Versions[]?,.DeleteMarkers[]?) | [.Key,.VersionId]')
# Remove project bucket configuration then the bucket itself.
aws s3api delete-bucket-website --bucket "$BUCKET" 2>/dev/null || true
aws s3api delete-bucket-policy --bucket "$BUCKET" 2>/dev/null || true
aws s3api delete-public-access-block --bucket "$BUCKET" 2>/dev/null || true
aws s3api delete-bucket --bucket "$BUCKET"
if aws s3api head-bucket --bucket "$BUCKET" >/dev/null 2>&1; then echo 'Bucket still exists' >&2; exit 1; fi
echo "Deleted project website bucket $BUCKET. OIDC role and shared provider were retained."
