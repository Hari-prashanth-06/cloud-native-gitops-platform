output "instance_id" {
  value = aws_instance.gitops.id
}

output "private_ip" {
  value = aws_instance.gitops.private_ip
}

output "public_ip" {
  value = aws_instance.gitops.public_ip
}
