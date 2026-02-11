terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.31.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

data "aws_ami" "name" {
    most_recent = true
    owners = ["099720109477"]

  
}
output "aws_ami" {
    value = data.aws_ami.name.id
    #value = data.aws_security_group.my_sg.id

  
}


#security group
data "aws_security_group" "my_sg" {
    tags = {
      mywebserver = "http"
    }
  
}


output "aws_sg" {
    #value = data.aws_ami.name.id
    value = data.aws_security_group.my_sg.id

  
}

data "aws_vpc" "my_vpc" {
    tags = {
      vpc = "http"
    }
}

output "aws_vpc" {
    value = data.aws_vpc.my_vpc.id
  
}

#AZ
data "aws_availability_zones" "names" {
    state = "available"
}

output "aws_availability_zone" {
  value = data.aws_availability_zones.names.id
}


#To get account details
data "aws_caller_identity" "name" {
  
}

output "caller_info" {
    value = data.aws_caller_identity.name.id
  
}

data "aws_region" "name" {
  
}

output "aws_region" {
    value = data.aws_region.name.description
  
}
resource "aws_instance" "Web_server" {
    ami = data.aws_ami.name.id
    instance_type = "t3.micro"

    tags = {
      Name = "Web_server"
    }
  
}
 