resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = { Name = "terraform-vpc" }
}

# Public Subnet
resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = element(var.availability_zones, 0)
  map_public_ip_on_launch = true

  tags = { Name = "public-subnet" }
}

# Private Subnets for RDS (2 AZs)
resource "aws_subnet" "private" {
  count                    = length(var.availability_zones)
  vpc_id                   = aws_vpc.main.id
  cidr_block               = cidrsubnet(var.vpc_cidr, 8, count.index + 2)
  availability_zone        = element(var.availability_zones, count.index)
  map_public_ip_on_launch  = false

  tags = { Name = "private-subnet-${count.index}" }
}
