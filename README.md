# Modulo Terraform AWS RDS

Este modulo crea la base de datos de la solucion usando Amazon RDS para MySQL.

## Recursos creados

- Security Group para RDS
- DB Subnet Group
- Instancia RDS MySQL
- Configuracion Multi-AZ mediante variable
- Backups basicos mediante variable

## Decisiones de red

RDS se crea en subnets privadas de base de datos y no es publico
(`publicly_accessible = false`). La base de datos no necesita estar expuesta a
Internet.

El Security Group de RDS solo acepta trafico desde el Security Group de la
aplicacion, usando el puerto `db_port`.

No se agregan reglas de salida en el Security Group de RDS. Para esta primera
version, la base de datos solo necesita recibir conexiones desde la aplicacion.

## Credenciales

`db_password` se recibe como variable sensible (`sensitive = true`). No tiene
valor por defecto, no se muestra como output y no debe subirse a GitHub con un
valor real.

## Disponibilidad y backups

`multi_az` queda habilitado por variable para mejorar la tolerancia a fallos.

`backup_retention_period` define cuantos dias se conservan los backups.

`skip_final_snapshot = true` simplifica la destruccion en un entorno academico.
En un entorno productivo convendria revisar esa politica antes de borrar una
base de datos.

## Variables

- `project_name`: nombre corto del proyecto.
- `environment`: ambiente de trabajo.
- `vpc_id`: ID de la VPC.
- `private_db_subnet_ids`: subnets privadas donde se crea RDS.
- `app_sg_id`: Security Group de la aplicacion.
- `db_name`: nombre de la base inicial.
- `db_username`: usuario administrador.
- `db_password`: password sensible del usuario administrador.
- `db_port`: puerto de la base de datos. Valor por defecto: `3306`.
- `engine`: motor de base de datos. Valor por defecto: `mysql`.
- `engine_version`: version del motor. Valor por defecto: `8.0`.
- `instance_class`: clase de instancia. Valor por defecto: `db.t3.micro`.
- `allocated_storage`: almacenamiento en GB. Valor por defecto: `20`.
- `multi_az`: habilita Multi-AZ. Valor por defecto: `true`.
- `backup_retention_period`: dias de retencion de backups. Valor por defecto: `7`.
- `skip_final_snapshot`: omite snapshot final al destruir. Valor por defecto: `true`.
- `deletion_protection`: proteccion contra eliminacion. Valor por defecto: `false`.
- `common_tags`: tags comunes para los recursos.

## Outputs

- `db_instance_id`
- `db_instance_arn`
- `db_endpoint`
- `db_address`
- `db_port`
- `db_name`
- `db_sg_id`
- `db_subnet_group_name`
