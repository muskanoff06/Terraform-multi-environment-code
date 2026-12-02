
#Create VPC

resource "aws_vpc" "myvpc" {
  cidr_block = "10.0.0.0/24"
  tags = {
    name = "my_vpc"
  }
}

# Create public subnet

resource "aws_subnet" "pubsb" {
  vpc_id = aws_vpc.myvpc.id
  cidr_block = "10.0.1.0/24"
}

# Create private subnet

resource "aws_subnet" "prisb" {
  vpc_id = aws_vpc.myvpc.id
  cidr_block = "10.0.2.0/24"
}


# Create internet gateway

resource "aws_internet_gateway" "ig" {
    vpc_id = aws_vpc.myvpc.id
  
}

# Create Route table

resource "aws_route_table" "rt" {
    vpc_id = aws_vpc.myvpc.id
    route = {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.ig.id
    }
  
}

# Create route table association

resource "aws_route_table_association" "pubrt" {
  gateway_id = aws_internet_gateway.ig.id
  route_table_id = aws_route_table.rt.id
}
