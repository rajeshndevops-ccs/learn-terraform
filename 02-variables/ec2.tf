resource "aws_instance" "mongodb" {
  instance_type= var.instance_type
  ami= var.ami_id
  vpc_security_group_ids = [aws_security_group.mongodb.id]

  tags = var.ec2_tags
}

resource "aws_security_group" "mongodb" {
  name        = "mongodb-sg"
  description = "Allow HTTP and SSH inbound traffic"

  ingress {
    from_port   = var.from_port
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = var.cidr_block
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "roboshop-mongodb"
  }
}