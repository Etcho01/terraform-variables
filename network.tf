# VPC
resource "aws_vpc" "custom_vpc1" {
  cidr_block = var.vpc_cidr_block
  tags = {
    Name = var.vpc_name
  }
}

# Internet Gateway
resource "aws_internet_gateway" "custom_igw1" {
  vpc_id = aws_vpc.custom_vpc1.id
  tags = {
    Name = var.igw_name
  }
}

# Elastic IP for NAT Gateway
resource "aws_eip" "custom_nat_eip1" {
  domain = "vpc"
  tags = {
    Name = var.nat_eip_name
  }
}

# NAT Gateway
resource "aws_nat_gateway" "custom_nat_gw1" {
  allocation_id = aws_eip.custom_nat_eip1.id
  subnet_id     = aws_subnet.custom_public_subnet1.id
  tags = {
    Name = var.nat_gw_name
  }
  depends_on = [aws_internet_gateway.custom_igw1]
}

# Public Subnet
resource "aws_subnet" "custom_public_subnet1" {
  vpc_id                  = aws_vpc.custom_vpc1.id
  cidr_block              = var.public_subnet_cidr
  map_public_ip_on_launch = true
  availability_zone       = var.availability_zone
  tags = {
    Name = var.public_subnet_name
  }
}

# Private Subnet
resource "aws_subnet" "custom_private_subnet1" {
  vpc_id            = aws_vpc.custom_vpc1.id
  cidr_block        = var.private_subnet_cidr
  availability_zone = var.availability_zone
  tags = {
    Name = var.private_subnet_name
  }
}

# Route Tables
resource "aws_route_table" "custom_public_rt" {
  vpc_id = aws_vpc.custom_vpc1.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.custom_igw1.id
  }

  tags = {
    Name = var.public_rt_name
  }
}

resource "aws_route_table" "custom_private_rt" {
  vpc_id = aws_vpc.custom_vpc1.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.custom_nat_gw1.id
  }

  tags = {
    Name = var.private_rt_name
  }
}

# Route Table Associations
resource "aws_route_table_association" "custom_pub_assoc1" {
  subnet_id      = aws_subnet.custom_public_subnet1.id
  route_table_id = aws_route_table.custom_public_rt.id
}

resource "aws_route_table_association" "custom_priv_assoc1" {
  subnet_id      = aws_subnet.custom_private_subnet1.id
  route_table_id = aws_route_table.custom_private_rt.id
}
