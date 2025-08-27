# VPC creation 
resource "aws_vpc" "webvpc" {
  cidr_block = var.cidr_block
  enable_dns_support = true
  enable_dns_hostnames = true
}

# public subnet creation
resource "aws_subnet" "web-public-subnet" {
  vpc_id                  = aws_vpc.webvpc.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true
  tags = {
    Name = "web-public-subnet"
  }
}

# public subnet creation
resource "aws_subnet" "web-public-subnet-2" {
  vpc_id                  = aws_vpc.webvpc.id
  cidr_block              = var.public_subnet_2_cidr
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true
  tags = {
    Name = "web-public-subnet-2"
  }
}


# private subnet creation
resource "aws_subnet" "web-private-subnet" {
  vpc_id                  = aws_vpc.webvpc.id
  cidr_block              = var.private_subnet_cidr
  map_public_ip_on_launch = false
  tags = {
    Name = "web-private-subnet"
  }
}

# second private subnet creation for ALB
resource "aws_subnet" "web-private-subnet-2" {
  vpc_id                  = aws_vpc.webvpc.id
  cidr_block              = var.private_subnet_2_cidr
  map_public_ip_on_launch = false

  tags = {
    Name = "web-private-subnet-2"
  }

 }
 
# Internet Gateway 
resource "aws_internet_gateway" "webappIGW" {
  vpc_id = aws_vpc.webvpc.id
}

resource "aws_eip" "nat" {
  domain = "vpc"
}

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.web-public-subnet.id
}


# Route table creation for public subnet 
resource "aws_route_table" "PublicRT" {
  vpc_id     = aws_vpc.webvpc.id
  
  
}

resource "aws_route" "PublicDefault" {
  route_table_id         = aws_route_table.PublicRT.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.webappIGW.id
}

# route table creation for private subnet
resource "aws_route_table" "PrivateRT" {
  vpc_id     = aws_vpc.webvpc.id
  
}

resource "aws_route" "PrivateDefault" {
  route_table_id         = aws_route_table.PrivateRT.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat.id
}

# route table association creation 
resource "aws_route_table_association" "a" {
  subnet_id      = aws_subnet.web-public-subnet.id
  route_table_id = aws_route_table.PublicRT.id

}

# route table association creation 
resource "aws_route_table_association" "b" {
  subnet_id          = aws_subnet.web-private-subnet.id
  route_table_id     = aws_route_table.PrivateRT.id
}

# route table association creation for private 2
resource "aws_route_table_association" "c" {
  subnet_id         = aws_subnet.web-private-subnet-2.id
  route_table_id    = aws_route_table.PrivateRT.id
}