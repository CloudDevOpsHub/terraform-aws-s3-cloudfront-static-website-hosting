output "website_url" {
  description = "The URL of the deployed website."
  value       = var.enable_cloudfront ? "https://${aws_cloudfront_distribution.website_distribution[0].domain_name}" : "http://${aws_s3_bucket.website_bucket.bucket}.s3-website-${var.aws_region}.amazonaws.com"
}

output "cloudfront_url" {
  description = "The URL of the CloudFront distribution."
  value       = var.enable_cloudfront ? aws_cloudfront_distribution.website_distribution[0].domain_name : null
}

output "s3_bucket_name" {
  description = "The name of the S3 bucket created for website hosting."
  value       = aws_s3_bucket.website_bucket.bucket
}