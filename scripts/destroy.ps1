param([switch]$ConfirmDestroy)
$ErrorActionPreference='Stop'
$expected='pochinki-restaurant-109573999710-eu-west-3'
$bucket=$env:S3_BUCKET
if(-not $ConfirmDestroy){throw 'Pass -ConfirmDestroy to delete the Pochinki website bucket.'}
if($bucket -ne $expected){throw "Refusing target '$bucket'; expected '$expected'."}
aws sts get-caller-identity | Out-Null
$uploads=(aws s3api list-multipart-uploads --bucket $bucket --output json | ConvertFrom-Json).Uploads
foreach($upload in $uploads){aws s3api abort-multipart-upload --bucket $bucket --key $upload.Key --upload-id $upload.UploadId; if($LASTEXITCODE -ne 0){throw 'Could not abort multipart upload'}}
$versions=aws s3api list-object-versions --bucket $bucket --output json | ConvertFrom-Json
foreach($obj in @($versions.Versions)+@($versions.DeleteMarkers)) { if($obj){aws s3api delete-object --bucket $bucket --key $obj.Key --version-id $obj.VersionId | Out-Null; if($LASTEXITCODE -ne 0){throw "Could not delete version of $($obj.Key)"}} }
aws s3api delete-bucket-website --bucket $bucket 2>$null
aws s3api delete-bucket-policy --bucket $bucket 2>$null
aws s3api delete-public-access-block --bucket $bucket 2>$null
aws s3api delete-bucket --bucket $bucket
if($LASTEXITCODE -ne 0){throw 'Bucket deletion failed'}
aws s3api head-bucket --bucket $bucket 2>$null
if($LASTEXITCODE -eq 0){throw 'Bucket still exists'}
Write-Output "Deleted $bucket. The project OIDC role and shared provider remain."
