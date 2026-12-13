$ErrorActionPreference='Stop'
if (-not $env:S3_BUCKET -or $env:S3_BUCKET -notmatch '^pochinki-restaurant-[a-z0-9-]+$') { throw 'Set valid project S3_BUCKET' }
if (-not $env:AWS_REGION) { throw 'Set AWS_REGION' }
aws sts get-caller-identity | Out-Null
foreach($page in @('index.html','about.html','menu.html','contact.html')) { if(-not(Test-Path $page)){throw "Missing $page"}; aws s3 cp $page "s3://$env:S3_BUCKET/$page" --content-type text/html --cache-control no-cache }
aws s3 sync assets "s3://$env:S3_BUCKET/assets" --cache-control 'public,max-age=31536000,immutable'
Write-Output "Deployed to http://$env:S3_BUCKET.s3-website.$env:AWS_REGION.amazonaws.com"
