resource "aws_security_group" "windows_sg" {
  name = "srini-windows-sg"
  description = "Security group for Windows SSM access"
  vpc_id = data.aws_vpc.default.id

  # Jenkins
  ingress {
    description = "Allow Jenkins"
    from_port = 8080
    to_port = 8080
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # SonarQube
  ingress {
    description = "Allow SonarQube"
    from_port = 9000
    to_port = 9000
    protocol = "tcp"
     cidr_blocks = ["0.0.0.0/0"]
  }

  # Outbound traffic
  egress {
    description = "Allow all outbound traffic"
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Srini-Windows-SG"
  }
}
