variable "project_name" {
  description = "Prefixo usado no nome de todos os recursos"
  type        = string
}

variable "ami_id" {
  description = "ID da AMI para a instância EC2 (placeholder para LocalStack)"
  type        = string
  default     = "ami-0c101f26f147fa7fd"
}

variable "instance_type" {
  description = "Tipo da instância EC2"
  type        = string
  default     = "t2.micro"
}

variable "subnet_id" {
  description = "ID da subnet onde a instância será criada"
  type        = string
}

variable "security_group_id" {
  description = "ID do security group associado à instância"
  type        = string
}

variable "iam_instance_profile" {
  description = "Nome do IAM instance profile associado à instância"
  type        = string
}
