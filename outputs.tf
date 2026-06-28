output "db_instance_id" {
  description = "ID de la instancia RDS."
  value       = aws_db_instance.this.id
}

output "db_instance_arn" {
  description = "ARN de la instancia RDS."
  value       = aws_db_instance.this.arn
}

output "db_endpoint" {
  description = "Endpoint completo de la instancia RDS."
  value       = aws_db_instance.this.endpoint
}

output "db_address" {
  description = "Direccion DNS de la instancia RDS."
  value       = aws_db_instance.this.address
}

output "db_port" {
  description = "Puerto de la instancia RDS."
  value       = aws_db_instance.this.port
}

output "db_name" {
  description = "Nombre de la base de datos inicial."
  value       = aws_db_instance.this.db_name
}

output "db_sg_id" {
  description = "ID del Security Group de RDS."
  value       = aws_security_group.db.id
}

output "db_subnet_group_name" {
  description = "Nombre del DB Subnet Group."
  value       = aws_db_subnet_group.this.name
}
