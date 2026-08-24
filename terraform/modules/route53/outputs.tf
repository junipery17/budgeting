output "zone_id" {
  description = "The hosted zone ID"
  value       = aws_route53_zone.this.zone_id
}

output "zone_name" {
  description = "The hosted zone name"
  value       = aws_route53_zone.this.name
}

output "name_servers" {
  description = "Name servers to set at the domain registrar"
  value       = aws_route53_zone.this.name_servers
}

output "certificate_arn" {
  description = "ARN of the validated ACM certificate"
  value       = aws_acm_certificate_validation.this.certificate_arn
}
