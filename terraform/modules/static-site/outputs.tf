output "bucket_name" {
  description = "Name of the S3 bucket (sync the static bundle here)"
  value       = aws_s3_bucket.this.bucket
}

output "bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = aws_s3_bucket.this.arn
}

output "distribution_id" {
  description = "CloudFront distribution ID (needed for cache invalidations)"
  value       = aws_cloudfront_distribution.this.id
}

output "distribution_domain_name" {
  description = "Default *.cloudfront.net domain of the distribution"
  value       = aws_cloudfront_distribution.this.domain_name
}

output "url" {
  description = "URL the site is served at"
  value       = "https://${coalesce(var.domain_name, aws_cloudfront_distribution.this.domain_name)}"
}
