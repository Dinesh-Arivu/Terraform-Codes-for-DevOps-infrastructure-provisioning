# EC2 instance
resource "aws_instance" "app_server" {
  ami           = "ami-0c02fb55956c7d316" # Amazon Linux 2
  instance_type = "t3.micro"
  tags = {
    Name        = "${var.app_name}-${var.environment}-server"
    Environment = var.environment
  }
}

# S3 bucket
resource "aws_s3_bucket" "app_bucket" {
  bucket = "${var.app_name}-${var.environment}-bucket"
  acl    = "private"
  tags = {
    Environment = var.environment
    Name        = "${var.app_name}-${var.environment}-bucket"
  }
}
