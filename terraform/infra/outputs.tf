# VPC / Subnets
output "vpc_id" { value = module.vpc.vpc_id }
output "public_subnets" { value = module.vpc.public_subnets }
output "private_mgmt" { value = local.private_mgmt_subnets }
output "private_eks" { value = local.private_eks_subnets }
output "private_db" { value = local.private_db_subnets }

# EKS
output "eks_cluster_name" { value = module.eks.cluster_name }
output "eks_cluster_endpoint" { value = module.eks.cluster_endpoint }
output "eks_node_sg_id" { value = module.eks.node_security_group_id }

# RDS
output "rds_endpoint" { value = aws_db_instance.mysql.address }
output "rds_sg_id" { value = aws_security_group.rds.id }

# EC2
output "bastion_id" { value = aws_instance.bastion.id }
output "mgmt_id" { value = aws_instance.mgmt.id }

