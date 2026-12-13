$ErrorActionPreference='Stop'
if (-not $env:S3_BUCKET) { throw 'Set S3_BUCKET' }
aws sts get-caller-identity | Out-Null
if (-not (Test-Path index.html)) { throw 'index.html missing' }
aws s3 sync . "s3://$env:S3_BUCKET" --exclude '.git/*' --exclude '.github/*' --exclude 'scripts/*' --exclude 'docs/*' --exclude 'infrastructure/*' --exclude 'repo/*' --cache-control 'public,max-age=300'
