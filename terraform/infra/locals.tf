locals {
  name = var.project

  public_subnets      = module.vpc.public_subnets
  private_subnets_all = module.vpc.private_subnets

  private_mgmt_subnets = slice(local.private_subnets_all, 0, 2)
  private_eks_subnets  = slice(local.private_subnets_all, 2, 4)
  private_db_subnets   = slice(local.private_subnets_all, 4, 6)

  common_tags = merge({ Project = local.name }, var.tags)
}

