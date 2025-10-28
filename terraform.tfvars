######### network.tfvars #########

aws_region     = "eu-west-1"
vpc_cidr_block = "10.1.0.0/16"
vpc_name       = "custom_vpc1"

igw_name     = "custom_igw1"
nat_eip_name = "custom_nat_eip1"
nat_gw_name  = "custom_nat_gw1"

public_subnet_cidr  = "10.1.1.0/24"
private_subnet_cidr = "10.1.2.0/24"
availability_zone   = "eu-west-1a"

public_subnet_name  = "custom_pub_subnet1"
private_subnet_name = "custom_priv_subnet1"

public_rt_name  = "custom_public_rt"
private_rt_name = "custom_private_rt"


########## compute.tfvars #########

instance_type = "t3.micro"
key_name      = "wsl-terraform-key"

public_ec2_name  = "custom_public_ec2"
private_ec2_name = "custom_private_ec2"

public_sg_name  = "public_sg"
private_sg_name = "private_sg"
