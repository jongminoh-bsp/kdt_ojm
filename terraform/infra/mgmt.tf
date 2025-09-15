# SSM용 Profile
resource "aws_iam_role" "mgmt" {
  name               = "${local.name}-mgmt-role"
  assume_role_policy = data.aws_iam_policy_document.ec2_trust.json
  tags               = local.common_tags
}

resource "aws_iam_role_policy_attachment" "mgmt_ssm_core" {
  role       = aws_iam_role.mgmt.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "mgmt" {
  name = "${local.name}-mgmt-profile"
  role = aws_iam_role.mgmt.name
}

resource "aws_instance" "mgmt" {
  ami                    = data.aws_ami.al2023.id
  instance_type          = var.mgmt_instance_type
  subnet_id              = local.private_mgmt_subnets[0]
  vpc_security_group_ids = [aws_security_group.mgmt.id]
  iam_instance_profile   = aws_iam_instance_profile.mgmt.name

  associate_public_ip_address = false

  tags = merge(local.common_tags, { Name = "${local.name}-mgmt" })
}

