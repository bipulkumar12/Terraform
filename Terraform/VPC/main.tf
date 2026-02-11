terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.30.0"
    }
  }
}

provider "aws" {
  # Configuration options
  region =  "us-east-1"
}

#Create VPC
resource "aws_vpc" "my_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "my_vpc"
  }
}

#Private subnet
resource "aws_subnet" "private_subnet" {
  cidr_block = "10.0.1.0/24"
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "private_subnet"
  }
}

#public subnet
resource "aws_subnet" "public_subnet" {
  cidr_block = "10.0.2.0/24"
  vpc_id = aws_vpc.my_vpc.id
  availability_zone = "us-east-1a"
  tags = {
    Name = "public_subnet"
  }
}
#igw
resource "aws_internet_gateway" "my_igw" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "my_igw"
  }
}
#routing
resource "aws_route_table" "my_rt" {
  vpc_id =  aws_vpc.my_vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.my_igw.id
  }
}

#assoication
resource "aws_route_table_association" "public-sub" {
  route_table_id = aws_route_table.my_rt.id
  subnet_id = aws_subnet.public_subnet.id
}
resource "aws_instance" "myserver" {
  ami = "ami-0b6c6ebed2801a5cb"
  instance_type = "t3.micro"
  subnet_id = aws_subnet.public_subnet.id

  tags ={
    Name = "Slave server"
  }
}