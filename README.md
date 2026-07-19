# ☁️ AWS Terraform Lab (LocalStack)

Infraestrutura como código (IaC) provisionando uma VPC, EC2, S3 e IAM na AWS — testada de ponta a ponta contra o **LocalStack**, uma implementação local da API da AWS. Nenhum recurso real é criado e o custo é sempre **zero**.

## Por que LocalStack

Rodar `terraform apply` direto contra uma conta AWS real durante o aprendizado é uma das formas mais comuns de tomar uma cobrança inesperada (NAT Gateway e Elastic IP ocioso são os maiores vilões). O LocalStack simula as APIs da AWS em um contêiner Docker, então o mesmo código Terraform que funcionaria em produção pode ser validado, aplicado e destruído localmente, sem risco e sem custo.

## Arquitetura

```
                         Internet
                            │
                     ┌──────▼──────┐
                     │   Internet   │
                     │   Gateway    │
                     └──────┬──────┘
                            │
   VPC (10.0.0.0/16)        │
   ┌────────────────────────┼───────────────────────┐
   │                 ┌──────▼──────┐                │
   │  Public Subnet  │   EC2 (web) │   Security Group│
   │  (10.0.1.0/24)  │             │   SSH restrito  │
   │                 └─────────────┘   + HTTP 80     │
   │                        │                        │
   │                 IAM Role (least privilege)       │
   │                        │                        │
   │                 ┌──────▼──────┐                │
   │                 │  S3 Bucket   │                │
   │                 │  (privado)   │                │
   │                 └─────────────┘                │
   │                                                  │
   │  Private Subnet (10.0.2.0/24) - sem rota externa │
   └──────────────────────────────────────────────────┘
```

## Decisões de segurança aplicadas

| Prática | Onde | Por quê |
|---|---|---|
| **Subnet privada sem rota de internet** | `network.tf` | Isola o que não precisa ser público — princípio de segmentação de rede. |
| **Security group restritivo** | `security.tf` | SSH liberado só para um CIDR específico (`var.allowed_ssh_cidr`), nunca `0.0.0.0/0`. |
| **IAM de menor privilégio** | `iam.tf` | A instância só tem permissão de `GetObject`/`ListBucket` no bucket do próprio projeto — não usa políticas gerenciadas amplas como `AmazonS3FullAccess`. |
| **Bucket S3 com acesso público bloqueado** | `storage.tf` | `aws_s3_bucket_public_access_block` impede que uma policy futura exponha o bucket sem querer. |
| **Criptografia em repouso (SSE-S3)** | `storage.tf` | Dados no bucket sempre criptografados por padrão. |
| **Versionamento do bucket** | `storage.tf` | Protege contra deleção ou sobrescrita acidental de objetos. |
| **Sem segredos no código** | `providers.tf`, `.gitignore` | Credenciais do LocalStack são fixas e não sensíveis; `*.tfvars` reais nunca são commitados. |

## Como rodar

Pré-requisitos: Docker, Docker Compose e [Terraform](https://developer.hashicorp.com/terraform/install) instalados.

```bash
git clone https://github.com/luciano-veiga/aws-terraform-localstack-lab.git
cd aws-terraform-localstack-lab

# 1. Sobe o LocalStack
docker compose up -d
docker compose logs -f localstack   # espere "Ready."

# 2. Prepara as variáveis
cp terraform.tfvars.example terraform.tfvars
# edite terraform.tfvars com seu IP, se quiser simular SSH restrito de verdade

# 3. Inicializa e aplica
terraform init
terraform plan
terraform apply
```

Verificando o que foi criado (via CLI da AWS apontando pro LocalStack):

```bash
aws --endpoint-url=http://localhost:4566 ec2 describe-vpcs
aws --endpoint-url=http://localhost:4566 s3 ls
```

Para destruir tudo (sem custo, mas é o hábito certo a construir):

```bash
terraform destroy
docker compose down -v
```

## Nota sobre a AMI

O `ami-...` em `compute.tf` é um placeholder aceito pelo LocalStack para simular a criação da instância. Para rodar contra uma conta AWS real, troque por um `data "aws_ami"` buscando a AMI mais recente da sua região (ex: Amazon Linux 2023) — deixei um comentário no arquivo indicando onde ajustar.

## Roadmap

- [ ] Adicionar workflow de GitHub Actions rodando `terraform fmt -check` e `terraform validate` no CI
- [ ] Adicionar `tfsec`/`checkov` para scan estático de segurança da infraestrutura
- [ ] Modularizar (`modules/network`, `modules/compute`, `modules/storage`) para reuso

## Stack

`Terraform` · `AWS (VPC, EC2, S3, IAM)` · `LocalStack` · `Docker` · `Docker Compose`

---

Projeto criado por [Luciano Veiga](https://www.linkedin.com/in/lucianoveiga-ti/) como parte de um portfólio prático em Cloud/DevSecOps.

## 📸 Evidências de execução

### LocalStack rodando
![docker ps](assets/01-localstack-running.png)

### Terraform init
![terraform init](assets/02-terraform-init.png)

### Terraform plan
![terraform plan](assets/03-terraform-plan.png)

### Terraform apply com sucesso
![terraform apply](assets/04-terraform-apply.png)

### VPC confirmada via AWS CLI
![aws vpc](assets/05-aws-vpc-verify.png)

### S3 confirmado via AWS CLI
![aws s3](assets/06-aws-s3-verify.png)

### IAM Role confirmada via AWS CLI
![aws iam](assets/07-aws-iam-verify.png)
