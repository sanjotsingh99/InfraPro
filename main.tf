provider "aws" {
  region = var.aws_region
}

resource "aws_default_vpc" "default" {}

resource "aws_security_group" "developer_sg" {

  name        = "developer-sg"
  description = "Developer SG"

  vpc_id = aws_default_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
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

resource "aws_key_pair" "developer_key" {

  key_name   = "terraform-key2"
  public_key = file("terraform-key2.pub")
}

resource "aws_instance" "developer_vm" {

  ami           = var.ami_id
  instance_type = var.instance_type

  key_name = aws_key_pair.developer_key.key_name

  vpc_security_group_ids = [
    aws_security_group.developer_sg.id
  ]

  tags = {
    Name = "Developer-VM"
  }

provisioner "local-exec" {

  command = <<EOT
sleep 60

ANSIBLE_HOST_KEY_CHECKING=False ansible-playbook \
-i '${self.public_ip},' \
-u ubuntu \
--private-key terraform-key2 \
ansible/developer.yml

EOT
}
}