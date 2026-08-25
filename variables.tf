variable "aws_region" {
  description = "The AWS region to create resources in."
  type        = string
  default     = "us-east-1"
}

variable "bucket_prefix" {
  description = "The prefix for the S3 bucket name."
  type        = string
  default     = "clouddevopshub-bucket"
}

variable "website_source_dir" {
  description = "The local directory containing the website files to upload to S3."
  type        = string
  default     = "./website"
}

variable "enable_cloudfront" {
  description = "Whether to create the CloudFront distribution and keep the S3 bucket private."
  type        = bool
  default     = false
}
