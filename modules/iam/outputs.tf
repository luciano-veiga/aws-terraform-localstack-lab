output "iam_instance_profile" {
  description = "Nome do IAM instance profile — passado para o módulo de compute"
  value       = aws_iam_instance_profile.ec2_profile.name
}
