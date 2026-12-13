#!/usr/bin/env bash
set -euo pipefail
: "${AWS_REGION:?Set AWS_REGION}" "${S3_BUCKET:?Set S3_BUCKET}"
[[ "$S3_BUCKET" =~ ^pochinki-restaurant-[a-z0-9-]+$ ]] || { echo 'Invalid project bucket name' >&2; exit 1; }
aws sts get-caller-identity >/dev/null
for page in index.html about.html menu.html contact.html; do test -s "$page" || { echo "Missing $page" >&2; exit 1; }; aws s3 cp "$page" "s3://$S3_BUCKET/$page" --content-type text/html --cache-control no-cache; done
aws s3 sync assets "s3://$S3_BUCKET/assets" --cache-control 'public,max-age=31536000,immutable'
echo "Deployed to http://$S3_BUCKET.s3-website.$AWS_REGION.amazonaws.com"
