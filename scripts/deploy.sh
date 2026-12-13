#!/usr/bin/env bash
set -euo pipefail
: "${S3_BUCKET:?Set S3_BUCKET}"
[[ "$S3_BUCKET" =~ ^pochinki-restaurant-[a-z0-9-]+$ ]] || { echo 'Invalid project bucket name' >&2; exit 1; }
aws sts get-caller-identity >/dev/null
aws s3 sync . "s3://$S3_BUCKET" --exclude '.git/*' --exclude '.github/*' --exclude 'scripts/*' --exclude 'docs/*' --exclude 'infrastructure/*' --exclude 'repo/*' --cache-control 'public,max-age=300'
