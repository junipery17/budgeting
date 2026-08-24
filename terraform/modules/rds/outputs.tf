output "address" {
  description = "Hostname of the RDS endpoint (no port)"
  value       = aws_db_instance.this.address
}

output "endpoint" {
  description = "Connection endpoint (host:port)"
  value       = aws_db_instance.this.endpoint
}

output "port" {
  description = "Port the DB listens on"
  value       = aws_db_instance.this.port
}

output "db_name" {
  description = "Name of the initial database"
  value       = aws_db_instance.this.db_name
}

output "username" {
  description = "Master username"
  value       = aws_db_instance.this.username
}

output "password" {
  description = "Generated master password"
  value       = random_password.master.result
  sensitive   = true
}

output "security_group_id" {
  description = "ID of the security group managing ingress to the DB"
  value       = aws_security_group.this.id
}
