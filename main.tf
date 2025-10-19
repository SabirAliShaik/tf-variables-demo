provider "aws" {
  region = var.region
}

resource "aws_vpc" "Vpc-Terraform" {
  cidr_block           = var.cidr_block
  enable_dns_hostnames = true

  tags = var.tags
}

resource "aws_internet_gateway" "Igw-Terraform" {
  vpc_id = aws_vpc.Vpc-Terraform.id

  tags = var.tags
}

resource "aws_subnet" "Subnet-Public-Terraform" {
  vpc_id            = aws_vpc.Vpc-Terraform.id
  cidr_block        = var.subnet_cidr_block
  availability_zone = var.availability_zone
}

resource "aws_route_table" "rt-Terraform" {
  vpc_id = aws_vpc.Vpc-Terraform.id

  route {
    cidr_block = var.rt_cidr_block
    gateway_id = aws_internet_gateway.Igw-Terraform.id
  }
  tags = var.tags
}
resource "aws_route_table_association" "rta-Public-Terraform" {
  subnet_id      = aws_subnet.Subnet-Public-Terraform.id
  route_table_id = aws_route_table.rt-Terraform.id
}

resource "aws_security_group" "allow_all" {
  name        = "allow_all"
  description = "Allow all inbound traffic"
  vpc_id      = aws_vpc.Vpc-Terraform.id

  ingress {
    from_port   = var.ingress_from_port
    to_port     = var.ingress_to_port
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "ec2-terraform" {
  ami                         = "ami-00271c85bf8a52b84" # Ubuntu
  availability_zone           = var.availability_zone
  instance_type               = "t2.micro"
  key_name                    = var.key_name
  subnet_id                   = aws_subnet.Subnet-Public-Terraform.id
  vpc_security_group_ids      = [aws_security_group.allow_all.id]
  associate_public_ip_address = var.ec2_associate_public_ip_address

  tags = var.tags
}
