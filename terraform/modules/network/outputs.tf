output "vpc_id" {
  value = aws_vpc.gitops_vpc.id
}

output "subnet_id" {
  value = aws_subnet.gitops_subnet.id
}

output "security_group_id" {
  value = aws_security_group.gitops_sg.id
}
