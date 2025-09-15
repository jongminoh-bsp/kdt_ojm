resource "aws_db_subnet_group" "mysql" {
  name       = "${local.name}-db-ojm-subnet"
  subnet_ids = local.private_db_subnets
  tags       = local.common_tags
}

resource "aws_db_instance" "mysql" {
  identifier        = "${local.name}-ojm-mysql"
  engine            = var.rds_engine
  engine_version    = var.rds_engine_version
  instance_class    = var.rds_instance_class
  allocated_storage = 20

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password
  port     = 3306

  multi_az            = true
  publicly_accessible = false
  storage_encrypted   = true
  deletion_protection = false
  skip_final_snapshot = true

  vpc_security_group_ids = [aws_security_group.rds.id]
  db_subnet_group_name   = aws_db_subnet_group.mysql.name

  tags = local.common_tags
}

