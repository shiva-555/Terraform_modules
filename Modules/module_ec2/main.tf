
resource "aws_instance" "aws-instance-dev" {
  ami           = var.ami
  instance_type = var.instance_type
  key_name      = "dev-key"
  tags = {
    "Name" = "Dev_Instance"
  }
}

