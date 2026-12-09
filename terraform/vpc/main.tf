resource "aws_vpc" "main_vpc" {
  tags = {
    Name = "production-devops-vpc"
  }
  cidr_block           = var.vpc_cidr
  instance_tenancy     = "default"
  enable_dns_hostnames = true
  enable_dns_support   = true

  lifecycle {
    precondition {
      condition     = local.az_count >= 3
      error_message = "At least three available Availability Zones are required."
    }
  }

}