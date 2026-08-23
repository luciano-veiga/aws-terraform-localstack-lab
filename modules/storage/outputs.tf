output "bucket_name" {
  description = "Nome do bucket S3 criado"
  value       = aws_s3_bucket.app_data.bucket
}

output "bucket_arn" {
  description = "ARN do bucket S3 — usado pelo módulo de IAM"
  value       = aws_s3_bucket.app_data.arn
}
