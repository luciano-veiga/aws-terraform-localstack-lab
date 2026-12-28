# aws-terraform-localstack-lab

Infraestrutura AWS modularizada em Terraform (VPC, EC2, S3, IAM, Security Groups), provisionada e validada localmente contra o LocalStack antes de qualquer custo em nuvem real.

> **Qual lab AWS é este?** Este é o lab 100% local com LocalStack, sem conta AWS e sem custo. Para labs por serviço na AWS real (com custo potencial), veja o [aws-infra-labs](https://github.com/luciano-veiga/aws-infra-labs).

## Arquitetura

A infraestrutura é dividida em cinco módulos, cada um responsável por um domínio:

modules/
- network/    VPC, subnets, internet gateway, route table
- security/   Security groups
- storage/    Bucket S3 (versionado, criptografado, acesso público bloqueado)
- iam/        Role e instance profile da EC2
- compute/    Instância EC2

Um main.tf na raiz orquestra os módulos, passando outputs de um como inputs de outro.

### Por que essa ordem: network -> security/storage -> iam -> compute

A ordem reflete a dependência real entre os recursos:

1. network primeiro: VPC e subnets são a base sobre a qual tudo o resto se apoia.
2. security e storage: security groups dependem da VPC; o bucket S3 não depende de compute.
3. iam: a role e a policy referenciam o bucket já criado.
4. compute: a instância EC2 consome tudo isso, entra na subnet certa, usa o security group certo, assume a role certa.

## Stack

- Terraform (HCL)
- LocalStack, simulando os serviços AWS localmente
- Provider hashicorp/aws

## Como rodar

Pré-requisitos: Docker, Terraform, AWS CLI.

docker compose up -d
terraform init
terraform plan
terraform apply -auto-approve
terraform output
aws --endpoint-url=http://localhost:4566 ec2 describe-instances --region us-east-1
terraform destroy -auto-approve

## Validação de ponta a ponta

O ciclo completo (subir, planejar, aplicar, validar, destruir) foi testado e comprovado: 15 recursos provisionados com sucesso, outputs corretos, depois destruídos limpo.

### 1. LocalStack rodando

![LocalStack rodando](assets/01-localstack-running.png)

### 2. Terraform init + plan

![Terraform init e plan](assets/02-terraform-init-plan.png)

### 3. Resumo do plano

Plan: 15 to add, 0 to change, 0 to destroy

![Resumo do plano](assets/03-plan-summary.png)

### 4. Apply completo

Apply complete! Resources: 15 added, 0 changed, 0 destroyed

![Apply completo](assets/04-terraform-apply-complete.png)

### 5. Validação direta no LocalStack

![Validação no LocalStack](assets/05-localstack-validation.png)

### 6. Destroy completo

Destroy complete! Resources: 15 destroyed

![Destroy completo](assets/06-terraform-destroy-complete.png)

## Próximos passos

- [ ] Testes automatizados com Terratest
- [ ] Pipeline de CI via GitHub Actions (terraform validate/plan + testes a cada push)

## O que este projeto prova

Terraform modular (network, security, storage, IAM e compute) validado localmente contra o LocalStack, sem custo na AWS real.

## Como funciona

Um `main.tf` na raiz orquestra os cinco módulos, passando outputs de um como inputs de outro; o LocalStack simula os serviços AWS (detalhes em "Arquitetura" e "Como rodar").

## Evidências

Validação local documentada neste README, com os comandos de verificação via AWS CLI contra o endpoint do LocalStack.

## Limitações

LocalStack simula a AWS, mas não é idêntico à nuvem real; comportamentos podem diferir ao aplicar numa conta de verdade.

## Status

Laboratório local em evolução.

## Autor

Feito por **Luciano Veiga** — Redes, Cloud e Segurança.

*Redes inteligentes. Pessoas conectadas.*
