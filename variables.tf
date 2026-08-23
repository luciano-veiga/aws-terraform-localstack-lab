variable "aws_region" {
  description = "Região AWS simulada pelo LocalStack"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Prefixo usado no nome de todos os recursos, para organização"
  type        = string
  default     = "localstack-lab"
}

variable "vpc_cidr" {
  description = "CIDR block da VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block da subnet pública"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR block da subnet privada"
  type        = string
  default     = "10.0.2.0/24"
}

variable "allowed_ssh_cidr" {
  description = "CIDR autorizado a acessar a instância via SSH. Em produção NUNCA use 0.0.0.0/0 aqui."
  type        = string
  default     = "203.0.113.0/24" # exemplo de bloco documentado (TEST-NET-3, RFC 5737) - substitua pelo seu IP real
}

variable "instance_type" {
  description = "Tipo da instância EC2"
  type        = string
  default     = "t2.micro"
}

variable "ami_id" {
  description = "ID da AMI para a instância EC2 (placeholder para LocalStack)"
  type        = string
  default     = "ami-0c101f26f147fa7fd"
}
