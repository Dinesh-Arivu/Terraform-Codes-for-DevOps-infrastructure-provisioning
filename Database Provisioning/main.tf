
# -------------------------
# VPC
# -------------------------
resource "aws_vpc" "db_vpc" {
  cidr_block           = "10.1.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = { Name = "${var.environment}-db-vpc" }
}

# -------------------------
# Subnets
# -------------------------
resource "aws_subnet" "db_subnet1" {
  vpc_id            = aws_vpc.db_vpc.id
  cidr_block        = "10.1.1.0/24"
  availability_zone = "us-east-1a"
}

resource "aws_subnet" "db_subnet2" {
  vpc_id            = aws_vpc.db_vpc.id
  cidr_block        = "10.1.2.0/24"
  availability_zone = "us-east-1b"
}

# -------------------------
# DB Subnet Group
# -------------------------
resource "aws_db_subnet_group" "db_subnet_group" {
  name       = "${var.environment}-db-subnet-group"
  subnet_ids = [aws_subnet.db_subnet1.id, aws_subnet.db_subnet2.id]

  tags = { Name = "${var.environment}-db-subnet-group" }
}

# -------------------------
# Security Group
# -------------------------
resource "aws_security_group" "db_sg" {
  name        = "${var.environment}-db-sg"
  description = "Allow DB access"
  vpc_id      = aws_vpc.db_vpc.id

  ingress {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = ["10.1.0.0/16"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "${var.environment}-db-sg" }
}

# -------------------------
# RDS MySQL
# -------------------------
resource "aws_db_instance" "rds_mysql" {
  identifier                 = "${var.environment}-mysql-db"
  engine                     = "mysql"
  engine_version             = "8.0"
  instance_class             = "db.t3.micro"
  allocated_storage          = 20
  name                       = lower("${replace(var.environment, "-", "_")}_db")  # fixed line
  username                   = var.rds_username
  password                   = var.rds_password
  multi_az                   = true
  storage_type               = "gp2"
  backup_retention_period    = 7
  skip_final_snapshot        = true
  publicly_accessible        = false
  vpc_security_group_ids     = [aws_security_group.db_sg.id]
  db_subnet_group_name       = aws_db_subnet_group.db_subnet_group.name
  auto_minor_version_upgrade = true

  tags = {
    Environment = var.environment
    Name        = "${var.environment}-RDS-MySQL"
  }
}

# -------------------------
# DynamoDB Table
# -------------------------
resource "aws_dynamodb_table" "app_table" {
  name         = "${var.environment}-app-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }

  point_in_time_recovery {
    enabled = true
  }

  tags = {
    Environment = var.environment
    Name        = "${var.environment}-DynamoDB-App"
  }
}


