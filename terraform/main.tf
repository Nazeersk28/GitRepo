resource "aws_instance" "app" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name        = var.key_name
  vpc_security_group_ids = [aws_security_group.app.id]

  tags = {
    Name = "appInstance"
  }
}
resource "aws_security_group" "app" {
  name        = "appSecurityGroup"
  description = "Allow SSH and HTTP traffic"
  vpc_id      = aws_vpc.main.id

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
  tags = {
    Name = "appSecurityGroup"
  }
}