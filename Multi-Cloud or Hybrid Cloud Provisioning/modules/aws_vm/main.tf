variable "environment" {}
variable "instance_type" {}

resource "aws_instance" "multi_cloud_ec2" {
  ami           = "ami-0c55b159cbfafe1f0" # Amazon Linux 2 in us-east-1
  instance_type = var.instance_type

  tags = {
    Name        = "${var.environment}-aws-vm"
    Environment = var.environment
  }
}

output "aws_instance_public_ip" {
  value = aws_instance.multi_cloud_ec2.public_ip
}
