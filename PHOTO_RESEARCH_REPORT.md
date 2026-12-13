# Pochinki Photo Research Report

## User-supplied real Pochinki photos
- Official logo: user supplied `610842181_122245740488246033_2104558095292249869_n.jpg`, optimized as `assets/brand/pochinki-logo.webp`.
- Team: user supplied `707866926_122265088214246033_6799451747366840611_n.jpg`, optimized as `assets/team/team-story.webp`.
- Branch storefront/sign: user supplied `759179820_1699133407869958_3155999930204099186_n.jpg`, optimized as `assets/restaurant/storefront/branch-front.webp`.

## Menu product photos
At the user's request, free Pexels stock photos were selected for visual similarity to the menu descriptions and compressed as WebP images. They are representative product illustrations, not actual photos of Pochinki's meals. The menu and home page disclose this. Each Pexels source URL is in `asset-manifest.csv` and `asset-manifest.json`.

Products included: UMP, M4, AKM, Pochinki, KAR, AWM, SCAR-L, and a fries serving suggestion. No generated images were used.

## Deployment identifiers
The supplied root and `/menu/Menu.html` URLs share one S3 bucket. The root endpoint previously served the site; `/menu/Menu.html` returned 404. The old project bucket is scheduled to be deleted and recreated once the updated static files are ready. The unrelated Terraform state bucket is not part of Pochinki.

AWS inventory in enabled regions found no running EC2 instances or RDS databases. The existing ECS service in `eu-west-3` had desired count zero and no running tasks; it is not part of Pochinki and was not changed.
