output "oidc_provider_arn" {
  description = "ARN of the GitHub OIDC provider"
  value       = aws_iam_openid_connect_provider.github.arn
}

output "roles" {
  description = "Map of role key to role ARN and name"
  value = {
    for key, role in aws_iam_role.github : key => {
      arn  = role.arn
      name = role.name
    }
  }
}
