output "vpc_id" {
  description = "ID da VPC criada"
  value       = module.network.vpc_id
}

output "public_subnet_id" {
  description = "ID da subnet pública"
  value       = module.network.public_subnet_id
}

output "private_subnet_id" {
  description = "ID da subnet privada"
  value       = module.network.private_subnet_id
}

output "instance_id" {
  description = "ID da instância EC2 criada"
  value       = module.compute.instance_id
}

output "s3_bucket_name" {
  description = "Nome do bucket S3 criado"
  value       = module.storage.bucket_name
}
