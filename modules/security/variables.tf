variable "project_name" {
  description = "Prefixo usado no nome de todos os recursos"
  type        = string
}

variable "vpc_id" {
  description = "ID da VPC onde o security group será criado"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR autorizado a acessar a instância via SSH. Em produção NUNCA use 0.0.0.0/0 aqui."
  type        = string
}
