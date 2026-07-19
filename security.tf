# Security group da instância pública: só libera SSH de um CIDR
# controlado e HTTP/HTTPS de saída para atualizações do sistema.
resource "aws_security_group" "web" {
  name        = "${var.project_name}-web-sg"
  description = "Permite SSH restrito e trafego web de saida"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "SSH apenas do CIDR autorizado"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]
  }

  ingress {
    description = "HTTP para a aplicacao web"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Saida liberada (atualizacoes, pacotes etc.)"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-web-sg"
  }
}
