module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = ">= 6.0.0"

  name            = "${var.project}-vpc"
  cidr            = var.vpc_cidr
  azs             = var.azs
  public_subnets  = ["10.30.10.0/24", "10.30.20.0/24"]
  private_subnets = ["10.30.11.0/24", "10.30.12.0/24", "10.30.13.0/24", "10.30.21.0/24", "10.30.22.0/24", "10.30.23.0/24"]

  enable_dns_hostnames = true
  enable_dns_support   = true

  enable_nat_gateway = true
  single_nat_gateway = true

  public_subnet_tags = {
    "kubernetes.io/role/elb" = "1"
    Tier                     = "public"
  }
  private_subnet_tags = {
    "kubernetes.io/role/internal-elb" = "1"
    Tier                              = "private"
  }

  tags = local.common_tags
}

