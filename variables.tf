variable "region" {
  description = "AWS region for main infrastructure"
  type        = string
}

variable "cidr_block" {} # default type is any - it means it can accept any type (string, number, bool, list, map, object, etc.)
variable "availability_zone" {
  description = "AWS availability zone for main infrastructure"
  type        = string
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default = {
    Environment = "Dev"
    Project     = "Terraform"
    owner       = "Sabir"
  }
}

variable "subnet_cidr_block" {}
variable "rt_cidr_block" {}
variable "key_name" {}
variable "ingress_from_port" {
  description = "Inbound rules for security groups"
  type        = number
}
variable "ingress_to_port" {
  description = "Outbound rules for security groups"
  type        = number
}

variable "ec2_associate_public_ip_address" {
  description = "Do you want to assign public IP address to EC2"
  type        = bool
}
