output "db_instance_endpoint" {
  value       = aws_db_instance.db_instance.endpoint
  description = "Point de terminaison de l'instance RDS"
}

output "db_instance_identifier" {
  value       = aws_db_instance.db_instance.id
  description = "Identifiant de l'instance RDS"
}

output "db_address" {
  value       = aws_db_instance.db_instance.address
  description = "Adresse de l'instance RDS (hôte)"
}

output "db_port" {
  value       = aws_db_instance.db_instance.port
  description = "Port de l'instance RDS"
}
