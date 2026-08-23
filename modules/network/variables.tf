variable "project_name" {
  description = "Prefixo usado no nome de todos os recursos, para organização"
  type        = string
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
