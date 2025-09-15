module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = ">= 6.9.0"

  name               = "${local.name}-eks"
  kubernetes_version = var.eks_version
  vpc_id             = module.vpc.vpc_id
  subnet_ids         = local.private_eks_subnets

  enable_cluster_creator_admin_permissions = true
  endpoint_public_access  = true
  endpoint_private_access = true

  eks_managed_node_groups = {
    default = {
      create         = true
      instance_types = [var.eks_instance_type]
      min_size       = var.eks_min
      max_size       = var.eks_max
      desired_size   = var.eks_desired
      subnets        = local.private_eks_subnets
      labels         = { role = "worker" }
      tags           = merge({ "Name" = "${local.name}-eks-node" }, local.common_tags)
    }
  }

  enable_irsa = true

  tags = merge({ "Name" = "${local.name}-eks" }, local.common_tags)
}

# RDS Ingress
resource "aws_security_group_rule" "rds_from_eks_nodes" {
  type                     = "ingress"
  description              = "MySQL from EKS nodes"
  security_group_id        = aws_security_group.rds.id
  from_port                = 3306
  to_port                  = 3306
  protocol                 = "tcp"
  source_security_group_id = module.eks.node_security_group_id
}

resource "aws_security_group_rule" "rds_from_mgmt" {
  type                     = "ingress"
  description              = "MySQL from MGMT"
  security_group_id        = aws_security_group.rds.id
  from_port                = 3306
  to_port                  = 3306
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.mgmt.id
}

