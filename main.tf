# =============================================================================
# Orquestração de módulos
# Ordem de dependência: network → security/storage → iam → compute
# =============================================================================

# --- Network (VPC, subnets, IGW, route tables) ---
module "network" {
  source = "./modules/network"

  project_name        = var.project_name
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
}

# --- Security (security group com SSH restrito) ---
module "security" {
  source = "./modules/security"

  project_name     = var.project_name
  vpc_id           = module.network.vpc_id
  allowed_ssh_cidr = var.allowed_ssh_cidr
}

# --- Storage (S3 bucket com versionamento, criptografia, acesso público bloqueado) ---
module "storage" {
  source = "./modules/storage"

  project_name = var.project_name
}

# --- IAM (role + instance profile com least privilege sobre o bucket) ---
module "iam" {
  source = "./modules/iam"

  project_name    = var.project_name
  s3_bucket_arn   = module.storage.bucket_arn
}

# --- Compute (instância EC2 na subnet pública) ---
module "compute" {
  source = "./modules/compute"

  project_name          = var.project_name
  ami_id                = var.ami_id
  instance_type         = var.instance_type
  subnet_id             = module.network.public_subnet_id
  security_group_id     = module.security.security_group_id
  iam_instance_profile  = module.iam.iam_instance_profile
}
