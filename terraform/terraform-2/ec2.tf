
resource "aws_instance" "ec2-practice" {
  ami = var.ami_id
  instance_type = var.instance_type
  key_name = var.key_name
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
  subnet_id = aws_subnet.public.id
  associate_public_ip_address = true
}


resource "aws_security_group" "allow_ssh" {
  name       = "allow-ssh"
  description = "Security group for EC2 instance"
  vpc_id = aws_vpc.main.id


  ingress {
    description = "SSH from anywhere"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "allow-ssh-sg"
  }
}