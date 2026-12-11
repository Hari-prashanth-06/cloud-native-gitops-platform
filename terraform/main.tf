terraform {
  backend "s3" {
    bucket       = "hari-gitops-terraform-state-633467654958"
    key          = "terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

module "network" {
  source = "./modules/network"
}

module "compute" {
  source            = "./modules/compute"
  subnet_id         = module.network.subnet_id
  security_group_id = module.network.security_group_id
  ami_id            = var.ami_id
  instance_type     = var.instance_type
}

variable "ami_id" {
  description = "AMI ID for the GitOps EC2 instance"
  type        = string
}
variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.small"

  validation {
    condition = contains(
      ["t3.micro", "t3.small", "t3.medium"],
      var.instance_type
    )
    error_message = "Instance type must be t3.micro, t3.small, or t3.medium."
  }
}
