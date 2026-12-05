# Ingress: Controls traffic coming into your EC2 instance.
# Egress: Controls traffic going out of your EC2 instance.
# Port 22: Used for SSH access.
# Protocol -1: Represents all protocols.
# 0.0.0.0/0: Represents all IPv4 addresses.

resource "aws_security_group" "sg" {
  vpc_id      = aws_vpc.myvpc.id
  description = "This is security group"

  tags = {
    Name = "sg"
  }

  # Incoming traffic (SSH)
  ingress {
    description = "Allow SSH traffic"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Outgoing traffic (Allow all)
  egress {
    description = "Allow all outgoing traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}







