# Created a Cryptographic Key 
resource "tls_private_key" "my_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Created the AWS Key Pair using the Public Key from above
resource "aws_key_pair" "deployer" {
  key_name   = var.key_name
  public_key = tls_private_key.my_key.public_key_openssh
}

# Saved the Private Key to a local .pem file
resource "local_file" "private_key" {
  content  = tls_private_key.my_key.private_key_pem
  filename = "${path.module}/../../${var.key_name}.pem" # Save in root folder
  file_permission = "0400"
}

# 4. Security Group (Open SSH and Port 1337 for Strapi)
resource "aws_security_group" "strapi_sg" {
  name        = "strapi-security-group"
  description = "Allow SSH and Strapi"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  
  # STRAPI PORT
  ingress {
    from_port   = 1337
    to_port     = 1337
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# 5. The EC2 Instance
resource "aws_instance" "strapi_server" {
  ami             = var.ami_id
  instance_type   = var.instance_type
  key_name        = aws_key_pair.deployer.key_name
  security_groups = [aws_security_group.strapi_sg.name]

  # User Data to Install Node.js 20
  user_data = <<-EOF
              #!/bin/bash
              
              # 1. Update and Install Node.js 20 (LTS)
              sudo apt-get update
              curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
              sudo apt-get install -y nodejs build-essential
              EOF

  tags = {
    Name = "Strapi-Server"
  }
}