output "vpc_id" {
    description = "VPC ID"
    value = aws_vpc.main.id
}

output "public_subnet_1_id" {
    description = "Public Subnet 1 ID"
    value = aws_subnet.public_subnet_1.id
}

output "public_subnet_2_id" {
    description = "Public Subnet 2 ID"
    value = aws_subnet.public_subnet_2.id
}

output "private_subnet_1_id" {
    description = "Private Subnet 1 ID"
    value = aws_subnet.private_subnet_1.id
}

output "private_subnet_2_id" {
    description = "Private Subnet 2 ID"
    value = aws_subnet.private_subnet_2.id
}

output "ec2_public_ip" {
    description = "EC2 Public IP"
    value = aws_instance.web.public_ip
}

output "rds_endpoint" {
    description = "RDS Endpoint"
    value = aws_db_instance.mysql.endpoint
}

