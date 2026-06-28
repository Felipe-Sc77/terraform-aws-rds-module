variable "project_name" {
  description = "Nombre corto del proyecto, usado para nombrar recursos."
  type        = string
}

variable "environment" {
  description = "Ambiente de trabajo, por ejemplo dev o prod."
  type        = string
}

variable "vpc_id" {
  description = "ID de la VPC donde se crea RDS."
  type        = string
}

variable "private_db_subnet_ids" {
  description = "IDs de las subnets privadas de base de datos."
  type        = list(string)
}

variable "app_sg_id" {
  description = "ID del Security Group de la aplicacion."
  type        = string
}

variable "db_name" {
  description = "Nombre de la base de datos inicial."
  type        = string
}

variable "db_username" {
  description = "Usuario administrador de la base de datos."
  type        = string
}

variable "db_password" {
  description = "Password del usuario administrador de la base de datos."
  type        = string
  sensitive   = true
}

variable "db_port" {
  description = "Puerto de la base de datos."
  type        = number
  default     = 3306
}

variable "engine" {
  description = "Motor de base de datos."
  type        = string
  default     = "mysql"
}

variable "engine_version" {
  description = "Version del motor de base de datos."
  type        = string
  default     = "8.0"
}

variable "instance_class" {
  description = "Clase de instancia RDS."
  type        = string
  default     = "db.t3.micro"
}

variable "allocated_storage" {
  description = "Almacenamiento asignado en GB."
  type        = number
  default     = 20
}

variable "multi_az" {
  description = "Habilita despliegue Multi-AZ."
  type        = bool
  default     = true
}

variable "backup_retention_period" {
  description = "Dias de retencion de backups."
  type        = number
  default     = 7
}

variable "skip_final_snapshot" {
  description = "Omite snapshot final al destruir la instancia."
  type        = bool
  default     = true
}

variable "deletion_protection" {
  description = "Protege la instancia contra eliminacion accidental."
  type        = bool
  default     = false
}

variable "common_tags" {
  description = "Tags comunes para los recursos."
  type        = map(string)
  default     = {}
}
