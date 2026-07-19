# Nota: o LocalStack simula a criação da instância (não roda uma VM real),
# então usamos uma AMI de exemplo. Contra a AWS real, seria uma AMI válida
# da sua região (ex: Amazon Linux 2023 mais recente via data source aws_ami).
resource "aws_instance" "web" {
  ami                         = "ami-0c101f26f147fa7fd" # placeholder, ver README
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.web.id]
  iam_instance_profile        = aws_iam_instance_profile.ec2_profile.name
  associate_public_ip_address = true

  tags = {
    Name = "${var.project_name}-web"
  }
}
