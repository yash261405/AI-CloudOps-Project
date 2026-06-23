resource "aws_security_group" "cloudops_sg" {
  name        = "cloudops-sg"
  description = "security group for AI CloudOps Project"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "Grafana"
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "Prometheus"
    from_port   = 9090
    to_port     = 9090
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
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-*"]
  }
}
resource "aws_instance" "cloudops_server" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type
  key_name = "cloudops-key"

  vpc_security_group_ids = [
    aws_security_group.cloudops_sg.id
  ]
  tags = {
    Name = var.instance_name
  }
}
