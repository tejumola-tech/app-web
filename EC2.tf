# ec2 creation 
resource "aws_instance" "webappec2" {
    count                   = 2
    ami                     = data.aws_ami.ubuntu.id
    instance_type           = var.instance_type
    subnet_id               = aws_subnet.web-private-subnet.id
    vpc_security_group_ids   = [aws_security_group.private_ec2_sg.id]
    key_name                = "NewProject"
}

# Security group for EC2s in private subnet
resource "aws_security_group" "private_ec2_sg" {
  name        = "private-ec2-sg"
  description = "Allow traffic from ALB and SSH (if needed)"
  vpc_id      = aws_vpc.webvpc.id

  ingress {
    description     = "Allow HTTP from ALB"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    #security_groups = [aws_security_group.alb_sg.id] # ALB security group
  }

  ingress {
    description = "Allow SSH from your Bastion host"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    security_groups = [aws_security_group.bastion_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "private-ec2-sg"
  }
}


resource "aws_instance" "bastion" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.web-public-subnet.id
  key_name               = "NewProject"
  associate_public_ip_address = true
  vpc_security_group_ids = [aws_security_group.bastion_sg.id]

  tags = { Name = "bastion-host" }
}

resource "aws_security_group" "bastion_sg" {
  name        = "bastion-sg"
  description = "Allow SSH from my IP"
  vpc_id      = aws_vpc.webvpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["75.183.230.128/32"]   # your public IP
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
