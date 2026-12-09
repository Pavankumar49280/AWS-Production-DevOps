resource "aws_subnet" "public_subnet1" {
  tags = {
    Name = "Public-subnet1"
  }
  vpc_id                  = aws_vpc.main_vpc.id
  map_public_ip_on_launch = true
  availability_zone       = local.azs[0]
  cidr_block              = "10.0.1.0/24"
}

resource "aws_subnet" "public_subnet2" {
  tags = {
    Name = "Public-subnet2"
  }
  vpc_id                  = aws_vpc.main_vpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = local.azs[1]
  map_public_ip_on_launch = true

}

resource "aws_subnet" "public_subnet3" {
  tags = {
    Name = "Public-subnet3"
  }
  vpc_id                  = aws_vpc.main_vpc.id
  cidr_block              = "10.0.3.0/24"
  availability_zone       = local.azs[2]
  map_public_ip_on_launch = true
}

resource "aws_subnet" "private_subnet1" {
  tags = {
    Name = "Private-subnet1"
  }
  vpc_id                  = aws_vpc.main_vpc.id
  cidr_block              = "10.0.11.0/24"
  availability_zone       = local.azs[0]
  map_public_ip_on_launch = false
}

resource "aws_subnet" "private_subnet2" {
  tags = {
    Name = "Private-subnet2"
  }
  vpc_id                  = aws_vpc.main_vpc.id
  cidr_block              = "10.0.12.0/24"
  availability_zone       = local.azs[1]
  map_public_ip_on_launch = false
}

resource "aws_subnet" "private_subnet3" {
  tags = {
    Name = "Private-subnet3"
  }
  vpc_id                  = aws_vpc.main_vpc.id
  cidr_block              = "10.0.13.0/24"
  availability_zone       = local.azs[2]
  map_public_ip_on_launch = false
}

resource "aws_internet_gateway" "my_igw" {
  tags = {
    Name = "Production-devops-igw"
  }

  vpc_id = aws_vpc.main_vpc.id
}

resource "aws_route_table" "public_rt" {
  tags = {
    Name = "production-public-rt"
  }
  vpc_id = aws_vpc.main_vpc.id
  route {
    gateway_id = aws_internet_gateway.my_igw.id
    cidr_block = "0.0.0.0/0"
  }

}

resource "aws_route_table_association" "public_subnet1_association" {
  subnet_id      = aws_subnet.public_subnet1.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_subnet2_association" {
  subnet_id      = aws_subnet.public_subnet2.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_subnet3_association" {
  subnet_id      = aws_subnet.public_subnet3.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_eip" "nat_eip1" {
  tags = {
    Name = "production-nat-eip1"
  }

  domain = "vpc"
}

resource "aws_eip" "nat_eip2" {
  tags = {
    Name = "production-nat-eip2"
  }
  domain = "vpc"
}

resource "aws_eip" "nat_eip3" {
  tags = {
    Name = "production-nat-eip3"
  }
  domain = "vpc"
}

resource "aws_nat_gateway" "nat_gw1" {
  tags = {
    Name = "production-nat-gw1"
  }
  allocation_id = aws_eip.nat_eip1.id
  subnet_id     = aws_subnet.public_subnet1.id
  depends_on = [
    aws_route_table_association.public_subnet1_association
  ]
}

resource "aws_nat_gateway" "nat_gw2" {
  tags = {
    Name = "production-nat-gw2"
  }

  allocation_id = aws_eip.nat_eip2.id
  subnet_id     = aws_subnet.public_subnet2.id
  depends_on = [
    aws_route_table_association.public_subnet2_association
  ]
}

resource "aws_nat_gateway" "nat_gw3" {
  tags = {
    Name = "production-nat-gw3"
  }
  allocation_id = aws_eip.nat_eip3.id
  subnet_id     = aws_subnet.public_subnet3.id
  depends_on = [
    aws_route_table_association.public_subnet3_association
  ]
}

resource "aws_route_table" "private_rt1" {
  tags = {
    Name = "production-private-rt1"
  }
  vpc_id = aws_vpc.main_vpc.id
  route {
    nat_gateway_id = aws_nat_gateway.nat_gw1.id
    cidr_block     = "0.0.0.0/0"
  }
}

resource "aws_route_table" "private_rt2" {
  tags = {
    Name = "production-private-rt2"
  }
  vpc_id = aws_vpc.main_vpc.id
  route {
    nat_gateway_id = aws_nat_gateway.nat_gw2.id
    cidr_block     = "0.0.0.0/0"
  }
}

resource "aws_route_table" "private_rt3" {
  tags = {
    Name = "production-private-rt3"
  }
  vpc_id = aws_vpc.main_vpc.id
  route {
    nat_gateway_id = aws_nat_gateway.nat_gw3.id
    cidr_block     = "0.0.0.0/0"
  }
}

resource "aws_route_table_association" "private_subnet1_association" {
  subnet_id      = aws_subnet.private_subnet1.id
  route_table_id = aws_route_table.private_rt1.id
}

resource "aws_route_table_association" "private_subnet2_association" {
  subnet_id      = aws_subnet.private_subnet2.id
  route_table_id = aws_route_table.private_rt2.id
}

resource "aws_route_table_association" "private_subnet3_association" {
  subnet_id      = aws_subnet.private_subnet3.id
  route_table_id = aws_route_table.private_rt3.id
}