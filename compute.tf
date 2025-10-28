
# Security Group for Public EC2
resource "aws_security_group" "public_sg" {
  name        = var.public_sg_name
  description = "Allow HTTP and SSH access"
  vpc_id      = aws_vpc.custom_vpc1.id

  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = var.public_sg_name
  }
}

# Security Group for Private EC2
resource "aws_security_group" "private_sg" {
  name        = var.private_sg_name
  description = "Allow SSH only from Public EC2 SG"
  vpc_id      = aws_vpc.custom_vpc1.id

  ingress {
    description     = "Allow SSH from public EC2 SG"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.public_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = var.private_sg_name
  }
}

# Public EC2 Instance
resource "aws_instance" "public_ec2" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.custom_public_subnet1.id
  vpc_security_group_ids      = [aws_security_group.public_sg.id]
  key_name                    = var.key_name
  associate_public_ip_address = true

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install -y httpd
              systemctl start httpd
              systemctl enable httpd
              echo "Hello ITI from Terraform (Mohamed Hesham Mohamed)" > /var/www/html/index.html
              EOF

  tags = {
    Name = var.public_ec2_name
  }
}

# Private EC2 Instance
resource "aws_instance" "private_ec2" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.custom_private_subnet1.id
  vpc_security_group_ids      = [aws_security_group.private_sg.id]
  key_name                    = var.key_name
  associate_public_ip_address = false

  tags = {
    Name = var.private_ec2_name
  }
}
