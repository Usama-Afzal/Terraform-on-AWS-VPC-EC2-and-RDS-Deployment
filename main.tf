#------------------------
#VPC
#------------------------
resource "aws_vpc" "main" {
    cidr_block = var.vpc_cidr
    enable_dns_support = true
    enable_dns_hostnames = true
    tags = {
        Name = "tarraform-main-vpc"
    }
}

#------------------------
#Public Subnets
#------------------------
resource "aws_subnet" "public_subnet_1" {
    vpc_id = aws_vpc.main.id
    cidr_block = var.public_subnet_1_cidr
    availability_zone = "${var.aws_region}a"
    tags = {
        Name = "tarraform-main-public-subnet-1"
    }
}

resource "aws_subnet" "public_subnet_2" {
    vpc_id = aws_vpc.main.id
    cidr_block = var.public_subnet_2_cidr
    availability_zone = "${var.aws_region}b"
    tags = {
        Name = "tarraform-main-public-subnet-2"
    }
}

#------------------------
#Private Subnets
#------------------------
resource "aws_subnet" "private_subnet_1" {
    vpc_id = aws_vpc.main.id
    cidr_block = var.private_subnet_1_cidr
    availability_zone = "${var.aws_region}a"
    tags = {
        Name = "tarraform-main-private-subnet-1"
    }
}

resource "aws_subnet" "private_subnet_2" {
    vpc_id = aws_vpc.main.id
    cidr_block = var.private_subnet_2_cidr
    availability_zone = "${var.aws_region}b"
    tags = {
        Name = "tarraform-main-private-subnet-2"
    }
}   

#------------------------
#INTERNET GATEWAY
#------------------------
resource "aws_internet_gateway" "main" {
    vpc_id = aws_vpc.main.id
    tags = {
        Name = "tarraform-main-igw"
    }
}

#------------------------
#Public Route Table
#------------------------
resource "aws_route_table" "public" {
    vpc_id = aws_vpc.main.id
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.main.id
    }
    tags = {
        Name = "tarraform-main-public-route-table"
    }
}

#------------------------
#Public Route Table Association
#------------------------
resource "aws_route_table_association" "public_route_table_association_1" {
    subnet_id = aws_subnet.public_subnet_1.id
    route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public_route_table_association_2" {
    subnet_id = aws_subnet.public_subnet_2.id
    route_table_id = aws_route_table.public.id
}

# ------------------------
# Security Group for EC2
# ------------------------
resource "aws_security_group" "ec2_sg" {
    name = "terraform-ec2-sg"
    description = "Security group for EC2 instance"
    vpc_id = aws_vpc.main.id

    ingress {
        description = "SSH access"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
        description = "HTTP access"
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        description = "All outbound traffic"
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
        Name = "terraform-ec2-sg"
    }
}

# ------------------------
# Security Group for RDS
# ------------------------
resource "aws_security_group" "rds_sg" {
    name = "terraform-rds-sg"
    description = "Security group for RDS instance"
    vpc_id = aws_vpc.main.id

    ingress {
        description = "MySQL access"
        from_port = 3306
        to_port = 3306
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        description = "All outbound traffic"
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
        Name = "terraform-rds-sg"
    }
}

# ------------------------
# EC2 Instance
# ------------------------
data "aws_ami" "amazon_linux" {
    most_recent = true
    filter {
        name = "name"
        values = ["al2023-ami-*-x86_64"]
    }  
    owners = ["amazon"]
}

resource "aws_instance" "web" {
    ami = data.aws_ami.amazon_linux.id
    instance_type = var.instance_type
    subnet_id = aws_subnet.public_subnet_1.id
    vpc_security_group_ids = [aws_security_group.ec2_sg.id]
    tags = {
        Name = "terraform-web-server"
    }
}

#-------------------------
#DB Subnet Group
#-------------------------
resource "aws_db_subnet_group" "main" {
    name = "terraform-db-subnet-group"
    subnet_ids = [aws_subnet.private_subnet_1.id, aws_subnet.private_subnet_2.id]
    tags = {
        Name = "terraform-db-subnet-group"
    }
}

# ------------------------
# RDS Instance
# ------------------------
resource "aws_db_instance" "mysql" {
    identifier = "terraform-rds-instance"
    engine = "mysql"
    engine_version = "8.0"
    instance_class = "db.t3.micro"
    username = var.db_username
    password = var.db_password
    allocated_storage = 20
    storage_type = "gp2"
    db_name = "mydb"
    db_subnet_group_name = aws_db_subnet_group.main.name
    vpc_security_group_ids = [aws_security_group.rds_sg.id]
    skip_final_snapshot = true
    publicly_accessible = false
    multi_az = false
    tags = {
        Name = "terraform-rds-instance"
    }
}

