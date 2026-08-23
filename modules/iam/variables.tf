variable "project_name" {
  description = "Prefixo usado no nome de todos os recursos"
  type        = string
}

variable "s3_bucket_arn" {
  description = "ARN do bucket S3 que a instância pode acessar (least privilege)"
  type        = string
}
