# S3 Static Website Hosting with CloudFront & Origin Access Control

A production-ready Terraform configuration for hosting static websites on AWS using Amazon S3, CloudFront CDN, and Origin Access Control (OAC) for secure content delivery with HTTPS.

## 📋 Table of Contents

- [Overview](#overview)
- [Architecture](#architecture)
- [Features](#features)
- [Prerequisites](#prerequisites)
- [Project Structure](#project-structure)
- [Quick Start](#quick-start)
- [Configuration](#configuration)
- [Deployment](#deployment)
- [Outputs](#outputs)
- [Cost Analysis](#cost-analysis)
- [Security](#security)
- [Troubleshooting](#troubleshooting)
- [Maintenance](#maintenance)
- [FAQ](#faq)

## Overview

This Terraform module creates static website hosting infrastructure on AWS. By default it uses S3 website hosting so it can be deployed while CloudFront account verification is pending. CloudFront and Origin Access Control (OAC) can be enabled after verification.

### What Gets Deployed

- **S3 Bucket**: Stores static website files
- **S3 Website Hosting**: Enabled by default for temporary direct hosting
- **CloudFront Distribution**: Optional CDN for fast content delivery with HTTPS
- **Origin Access Control (OAC)**: Secures S3 access when CloudFront is enabled

## Architecture

```
Default: Users → S3 Website (Public)
Optional: Users → CloudFront (Public) → OAC (Authentication) → S3 Bucket (Private)
```

## Prerequisites

- Terraform >= 1.0
- AWS Account with appropriate permissions
- AWS CLI configured with credentials
- Website files in the `website/` directory

## File Structure

```
S3WebHosting/
├── main.tf              # Primary resource definitions
├── provider.tf          # AWS provider configuration
├── variables.tf         # Input variables
├── outputs.tf           # Output values
└── website/             # Static website files
    ├── index.html
    ├── style.css
    └── script.js
```

## Variables

- `bucket_prefix`: Prefix for S3 bucket name (auto-generates unique name)
- `website_source_dir`: Path to website files directory (default: `./website`)
- `enable_cloudfront`: Set to `true` after AWS verifies the account (default: `false`)

## Usage

1. **Initialize Terraform:**

   ```bash
   terraform init
   ```

2. **Plan the deployment:**

   ```bash
   terraform plan
   ```

3. **Apply the configuration:**

   ```bash
   terraform apply
   ```

4. **Get the website URL:**
   ```bash
   terraform output website_url
   ```

## Outputs

- `website_url`: URL of the deployed website
- `cloudfront_url`: CloudFront domain name when CloudFront is enabled
- `s3_bucket_name`: Name of the created S3 bucket

## Security Features

With the default settings, the S3 bucket is publicly readable and serves the site over HTTP.
Set `enable_cloudfront = true` after account verification to restore private S3 access, CloudFront, HTTPS, and caching.

## Cost Optimization

- Uses PriceClass_100 for CloudFront (lowest cost tier)
- S3 website hosting is intended only as a temporary option
- CloudFront caching reduces S3 data transfer costs

## Cleanup

To destroy all resources:

```bash
terraform destroy
```

## Notes

- The S3 bucket name is auto-generated with a random suffix to ensure global uniqueness
- CloudFront distribution may take 10-15 minutes to deploy
- Website files are automatically uploaded to S3 during deployment
