#############network.tf variables

variable "aws_region" {
  description = "AWS region to deploy resources in"
  type        = string
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "vpc_name" {
  description = "Name tag for the VPC"
  type        = string
}

variable "igw_name" {
  description = "Name tag for Internet Gateway"
  type        = string
}

variable "nat_eip_name" {
  description = "Name tag for NAT Elastic IP"
  type        = string
}

variable "nat_gw_name" {
  description = "Name tag for NAT Gateway"
  type        = string
}

variable "public_subnet_cidr" {
  description = "CIDR block for public subnet"
  type        = string
}

variable "private_subnet_cidr" {
  description = "CIDR block for private subnet"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone for subnets"
  type        = string
}

variable "public_subnet_name" {
  description = "Name tag for public subnet"
  type        = string
}

variable "private_subnet_name" {
  description = "Name tag for private subnet"
  type        = string
}

variable "public_rt_name" {
  description = "Name tag for public route table"
  type        = string
}

variable "private_rt_name" {
  description = "Name tag for private route table"
  type        = string
}

#############compute.tf variables

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "key_name" {
  description = "Key pair name for EC2 instances"
  type        = string
}

variable "public_ec2_name" {
  description = "Name tag for the public EC2 instance"
  type        = string
}

variable "private_ec2_name" {
  description = "Name tag for the private EC2 instance"
  type        = string
}

variable "public_sg_name" {
  description = "Security group name for the public instance"
  type        = string
}

variable "private_sg_name" {
  description = "Security group name for the private instance"
  type        = string
}

