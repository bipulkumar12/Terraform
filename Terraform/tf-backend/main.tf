terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.30.0"
    }
  }
  backend "s3" {
        
    }
}


provider "aws" {
  region =  "eu-north-1"
}
resource "aws_instance" "myserver" {
  ami = "ami-04233b5aecce09244"
  instance_type = "t3.micro"

  tags ={
    Name = "Slave server"
  }
}