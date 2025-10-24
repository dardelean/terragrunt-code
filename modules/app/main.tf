variable "name_prefix"   { type = string }
variable "instance_type" { type = string }
variable "subnet_id"     { type = string }
variable "vpc_id"        { type = string }
variable "allowed_cidrs" { type = list(string) }
variable "tags"          { type = map(string) }
variable "env"          { type = string }

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["137112412989"] # Amazon
  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

resource "aws_security_group" "web" {
  name        = "${var.name_prefix}-web-sg"
  vpc_id      = var.vpc_id
  description = "Allow SSH and HTTP"
  tags        = merge(var.tags, { Name = "${var.name_prefix}-web-sg" })

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidrs
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidrs
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "web" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [aws_security_group.web.id]
  user_data = <<-EOT
    #!/bin/bash
    echo "Hello from ${var.name_prefix}" > /var/www/html/index.html
    dnf install -y nginx
    systemctl enable --now nginx
    echo "Hello from ${var.name_prefix}" > /usr/share/nginx/html/index.html
  EOT
  tags = merge(var.tags, { Name = "${var.name_prefix}-web" })
}

output "instance_id" { value = aws_instance.web.id }
output "public_ip"   { value = aws_instance.web.public_ip }
