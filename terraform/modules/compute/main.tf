resource "aws_instance" "gitops" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  key_name                    = "gitops-KP"
  iam_instance_profile        = "Terraform-EC2-Role"
  associate_public_ip_address = true
  vpc_security_group_ids      = [var.security_group_id]

  ebs_optimized                        = true
  monitoring                           = false
  source_dest_check                    = true
  disable_api_termination              = false
  instance_initiated_shutdown_behavior = "stop"

  credit_specification {
    cpu_credits = "unlimited"
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
    http_protocol_ipv6          = "disabled"
    instance_metadata_tags      = "disabled"
  }

  root_block_device {
    volume_size           = 30
    volume_type           = "gp3"
    encrypted             = false
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
  }

  tags = {
    Name = "Gitops-EC2"
  }

  lifecycle {
    prevent_destroy = true
  }
}
