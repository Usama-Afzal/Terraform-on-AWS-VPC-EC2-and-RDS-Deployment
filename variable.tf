variable "aws_region" {
    description = "AWS region for resources"
    type = string
    default = "us-east-1"
}

variable "vpc_cidr" {
    description = "CIDR block for VPC"
    type = string
    default = "10.0.0.0/16"
}

variable "public_subnet_1_cidr" {
    description = "CIDR block for subnet"
    type = string
    default = "10.0.1.0/24"
}

variable "public_subnet_2_cidr" {
    description = "CIDR block for subnet"
    type = string
    default = "10.0.2.0/24"
}

variable "private_subnet_1_cidr" {
    description = "CIDR block for subnet"
    type = string
    default = "10.0.3.0/24"
}

variable "private_subnet_2_cidr" {
    description = "CIDR block for subnet"
    type = string
    default = "10.0.4.0/24"
}

variable "instance_type" {
    description = "Instance type for EC2 instance"
    type = string
    default = "t2.micro"
}

variable "db_username" {
    description = "Username for RDS instance"
    type = string
    default = "admin"
}

variable "db_password" {
    description = "Password for RDS instance"
    type = string
    sensitive = true
}


