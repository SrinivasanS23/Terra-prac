resource "aws_instance" "srini_instance" {

  ami = var.ami_id
  instance_type = var.instance_type
  key_name = var.key_name

  subnet_id = sort(data.aws_subnets.default.ids)[0]

  vpc_security_group_ids = [
    aws_security_group.windows_sg.id
  ]

  associate_public_ip_address = true

  iam_instance_profile = aws_iam_instance_profile.ssm_profile.name

  root_block_device {
    volume_size = 30
    volume_type = "gp3"
    encrypted = true
  }

  metadata_options {
    http_tokens = "required"
  }

  tags = {
    Name = var.instance_name
  }

  depends_on = [
    aws_iam_role_policy_attachment.ssm_policy
  ]
}
