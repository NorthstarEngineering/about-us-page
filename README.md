# Pochinki Restaurant

Static Stitch website for Pochinki Burger. Pages: `index.html`, `about.html`, `menu.html`, `contact.html`. The supplied Stitch export uses Tailwind CDN and Google Fonts.

## Deployment
S3 static website hosting; GitHub Actions deploys `main` using AWS OIDC. Configure repository variables `AWS_ROLE_ARN`, `S3_BUCKET`, and `AWS_REGION`.
