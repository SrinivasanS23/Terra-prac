output "instance_id" {
  value = aws_instance.srini_instance.id
}

output "public_ip" {
  value = aws_instance.srini_instance.public_ip
}

output "private_ip" {
  value = aws_instance.srini_instance.private_ip
}

output "vpc_id" {
  value = data.aws_vpc.default.id
}

output "subnet_id" {
  value = aws_instance.srini_instance.subnet_id
}
