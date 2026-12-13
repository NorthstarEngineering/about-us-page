param([switch]$ConfirmDestroy)
if (-not $ConfirmDestroy) { throw 'Pass -ConfirmDestroy to delete the project bucket.' }
$bucket=$env:S3_BUCKET
if ($bucket -notmatch '^pochinki-restaurant-[a-z0-9-]+$') { throw 'Invalid project bucket name.' }
aws s3 rm "s3://$bucket" --recursive
aws s3api delete-bucket --bucket $bucket
