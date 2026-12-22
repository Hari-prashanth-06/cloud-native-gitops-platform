moved {
  from = aws_instance.gitops
  to   = module.compute.aws_instance.gitops
}

moved {
  from = aws_security_group.gitops_sg
  to   = module.network.aws_security_group.gitops_sg
}

moved {
  from = aws_vpc.gitops_vpc
  to   = module.network.aws_vpc.gitops_vpc
}

moved {
  from = aws_subnet.gitops_subnet
  to   = module.network.aws_subnet.gitops_subnet
}

moved {
  from = aws_internet_gateway.gitops_igw
  to   = module.network.aws_internet_gateway.gitops_igw
}

moved {
  from = aws_route_table.gitops_rt
  to   = module.network.aws_route_table.gitops_rt
}

moved {
  from = aws_default_network_acl.gitops_nacl
  to   = module.network.aws_default_network_acl.gitops_nacl
}
