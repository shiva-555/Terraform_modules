# Vpc creation 

resource "aws_vpc" "vpc-dev" {
  cidr_block = var.vpc_cidr

  tags = {
    Name = "Dev-Vpc"
  }
}

# Public subnet

resource "aws_subnet" "public_subnet_dev" {
  vpc_id                  = aws_vpc.vpc-dev.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = var.az
  map_public_ip_on_launch = true

  tags = {
    Name = "Public-subnet-dev"
  }
}

resource "aws_subnet" "public_subnet_dev_2" {
  vpc_id                  = aws_vpc.vpc-dev.id
  cidr_block              = var.public_subnet_cidr_2
  availability_zone       = var.az2
  map_public_ip_on_launch = true

  tags = {
    Name = "Public-subnet-dev_2"
  }
}

# Internet Gateway
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc-dev.id

  tags = {
    Name = "dev-igw"
  }
}

# Route Table
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.vpc-dev.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "public-rt"
  }
}

# Route Table Association
resource "aws_route_table_association" "public_assoc" {
  subnet_id      = aws_subnet.public_subnet_dev.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_assoc_2" {
  subnet_id      = aws_subnet.public_subnet_dev_2.id
  route_table_id = aws_route_table.public_rt.id
}
